# Calcola il <lastmod> della sitemap dalla data di modifica vera, presa da git.
#
# Prima le pagine senza `date` prendevano site.time, cioè l'ora della build:
# col rebuild giornaliero di pages.yml risultavano modificate ogni mattina.
# I post avevano il difetto opposto: sempre la data di pubblicazione, anche
# dopo una correzione. Google usa lastmod solo se lo trova affidabile.
#
# La data è la più recente fra:
# - l'ultimo commit del file della pagina o del post;
# - l'ultimo commit dei file _data/index/*.yml che la pagina mostra (CV,
#   progetti, home), cercati nel contenuto, nel layout e negli include;
# - la data di pubblicazione del post o, per home, blog e categorie, il giorno
#   in cui è entrato in elenco l'ultimo post (il primo commit, se è successivo
#   alla data del post: le traduzioni tengono la data dell'originale).
# Layout, CSS e testi comuni (_data/i18n.yml) non contano: cambiano la veste
# di tutto il sito, non il contenuto di una pagina.
#
# Il risultato va in `sitemap_lastmod`, letto da sitemap.xml. Se git non c'è o
# il clone è parziale (actions/checkout senza fetch-depth: 0) le date sarebbero
# false: in quel caso resta vuoto e sitemap.xml omette <lastmod>.
require "open3"
require "time"

module SitemapLastmod
  class Generator < Jekyll::Generator
    safe true
    priority :low # dopo blog_pagination.rb

    def generate(site)
      @site = site
      dates = commit_dates
      return if dates.nil?

      site.posts.docs.each do |post|
        post.data["sitemap_lastmod"] = [dates[post.relative_path], post.date].compact.max
      end

      site.pages.each do |page|
        next if page.is_a?(Jekyll::PageWithoutAFile)

        sources = [page.path] + data_files(page)
        candidates = sources.map { |path| dates[path] } << newest_listed_post(page)
        page.data["sitemap_lastmod"] = candidates.compact.max
      end
    end

    private

    # { "percorso/file" => Time dell'ultimo commit }, con una sola chiamata a git.
    # Riempie anche @added, con la data del primo commit di ogni file.
    def commit_dates
      if git("rev-parse", "--is-shallow-repository")&.strip != "false"
        Jekyll.logger.warn "Sitemap:", "storia git assente o parziale, <lastmod> omesso"
        return nil
      end

      log = git("-c", "core.quotepath=false", "log", "--format=commit %cI", "--name-only", "--relative")
      return nil if log.nil?

      dates = {}
      @added = {}
      current = nil
      log.each_line(chomp: true) do |line|
        if line.start_with?("commit ")
          current = Time.iso8601(line.delete_prefix("commit "))
        elsif !line.empty?
          dates[line] = [dates[line], current].compact.max
          @added[line] = [@added[line], current].compact.min
        end
      end
      dates
    end

    def git(*args)
      out, status = Open3.capture2("git", "-C", @site.source, *args)
      status.success? ? out.force_encoding("UTF-8") : nil
    rescue Errno::ENOENT
      nil
    end

    def data_files(page)
      layout = @site.layouts[page.data["layout"]]
      names = data_names(page.content.to_s + (layout ? layout.content.to_s : ""))
      names.uniq.map { |name| "_data/index/#{name}.yml" }
    end

    def data_names(source)
      names = source.scan(/site\.data\.index\.(\w+)/).flatten
      source.scan(/{%-?\s*include\s+([\w\/.-]+)/).flatten.uniq.each do |include_name|
        file = File.join(@site.source, "_includes", include_name)
        names += data_names(File.read(file, encoding: "UTF-8")) if File.file?(file)
      end
      names
    end

    def newest_listed_post(page)
      posts =
        case page.data["layout"]
        when "home", "blog-index" then @site.posts.docs
        when "category" then @site.categories[page.data["category"]] || []
        else return nil
        end
      posts.select { |post| post.data["lang"] == page.data["lang"] }
           .map { |post| [post.date, @added[post.relative_path]].compact.max }.max
    end
  end
end
