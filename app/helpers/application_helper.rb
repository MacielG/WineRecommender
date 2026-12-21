module ApplicationHelper
  # Format currency values
  def format_price(price)
    number_to_currency(price, unit: "$", precision: 2)
  end

  # Format ratings with stars
  def format_rating(rating)
    return "N/A" if rating.nil?
    
    full_stars = rating.floor
    has_half = (rating % 1) >= 0.5
    empty_stars = 5 - full_stars - (has_half ? 1 : 0)
    
    stars = "★" * full_stars
    stars += "½" if has_half
    stars += "☆" * empty_stars
    
    "#{stars} #{rating}/5.0"
  end

  # Get badge color based on score
  def score_badge_class(score)
    case score
    when 80..100
      "bg-success"
    when 60..79
      "bg-info"
    when 40..59
      "bg-warning"
    else
      "bg-danger"
    end
  end

  # Format recommendation score percentage
  def format_score(score)
    number_to_percentage(score, precision: 1)
  end

  # Display flash messages with Bootstrap classes
  def bootstrap_alert_class(message_type)
    case message_type.to_sym
    when :notice
      "alert-success"
    when :alert
      "alert-danger"
    when :warning
      "alert-warning"
    when :info
      "alert-info"
    else
      "alert-secondary"
    end
  end

  # Truncate text with ellipsis
  def truncate_text(text, length = 100)
    truncate(text, length: length, omission: "...")
  end

  # Format datetime
  def format_datetime(datetime)
    return "" if datetime.nil?
    datetime.strftime("%B %d, %Y at %I:%M %p")
  end

  # Format date only
  def format_date(date)
    return "" if date.nil?
    date.strftime("%B %d, %Y")
  end

  # Check if user can edit wine
  def can_edit_wine?(wine)
    current_user && (current_user == wine.user || current_user.admin?)
  end

  # Get wine color emoji
  def wine_color_emoji(grape_type)
    case grape_type&.downcase
    when /cabernet|merlot|syrah|pinot noir|tempranillo|nebbiolo/
      "🍷" # Red wine
    when /chardonnay|sauvignon|riesling|pinot grigio|albari/
      "🥂" # White wine
    when /moscato|prosecco|champagne/
      "✨" # Sparkling
    else
      "🍇" # Generic
    end
  end

  # Build breadcrumb navigation
  def breadcrumb_link(name, path)
    link_to name, path, class: "breadcrumb-item"
  end

  # Check if current page is active
  def active_page?(path)
    current_page?(path) ? "active" : ""
  end

  # Format region with emoji
  def region_with_emoji(region)
    emoji = case region&.downcase
            when /bordeaux|burgundy|loire|rhone|alsace|champagne/
              "🇫🇷" # France
            when /napa|sonoma|california|oregon|washington/
              "🇺🇸" # USA
            when /tuscany|piedmont|veneto/
              "🇮🇹" # Italy
            when /rioja|ribera|priorat/
              "🇪🇸" # Spain
            when /douro|alentejo/
              "🇵🇹" # Portugal
            when /barossa|margaret|hunter/
              "🇦🇺" # Australia
            when /marlborough|central otago/
              "🇳🇿" # New Zealand
            else
              "🍇" # Generic
            end
    "#{emoji} #{region}"
  end

  # Generate recommendation reason badge
  def reason_badge(reason)
    content_tag(:span, reason, class: "badge bg-light text-dark")
  end

  # Pagination helper
  def pagination_exists?(collection)
    collection.respond_to?(:total_pages) && collection.total_pages > 1
  end

  # Format large numbers with abbreviations
  def format_number(number)
    number_with_precision(number, precision: 2, delimiter: ",")
  end

  # Build grid class for responsive design
  def grid_class(columns = 3)
    case columns
    when 1
      "col-md-12"
    when 2
      "col-md-6"
    when 3
      "col-md-4"
    when 4
      "col-md-3"
    else
      "col-md-#{12 / columns}"
    end
  end

  # Get achievement badge for user milestones
  def user_achievement(user)
    recommendations_count = user.recommendations.count
    
    case recommendations_count
    when 0..10
      "🌱 Newcomer"
    when 11..25
      "🍇 Wine Enthusiast"
    when 26..50
      "🍾 Connoisseur"
    when 51..100
      "👑 Master Sommelier"
    else
      "✨ Legend"
    end
  end

  # Create social sharing buttons (if needed)
  def share_buttons(title, url)
    twitter_url = "https://twitter.com/intent/tweet?text=#{CGI.escape(title)}&url=#{CGI.escape(url)}"
    facebook_url = "https://www.facebook.com/sharer/sharer.php?u=#{CGI.escape(url)}"
    
    content_tag :div, class: "share-buttons" do
      link_to("Share on Twitter", twitter_url, target: "_blank", class: "btn btn-sm btn-info") +
        link_to("Share on Facebook", facebook_url, target: "_blank", class: "btn btn-sm btn-primary")
    end
  end
end
