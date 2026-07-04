$file = "c:\Users\User\OneDrive\Desktop\PORTFOLIO\MY-PORTFOLIO-main\index.html"
$content = Get-Content $file -Raw

$old = '<div class="contact-info">
                    <p>
                        I''m always open to discussing new projects, creative ideas or opportunities to be part of your vision. Feel free to reach out using the form or through my social media profiles.
                    </p>'

$new = '<div class="contact-info">
                    <div class="contact-image">
                        <img src="https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800&auto=format&fit=crop" alt="Get In Touch">
                        <div class="contact-image-caption">Let''s build something great together</div>
                    </div>
                    <p>
                        I''m always open to discussing new projects, creative ideas or opportunities to be part of your vision. Feel free to reach out using the form or through my social media profiles.
                    </p>'

if ($content -match [regex]::Escape('<div class="contact-info">')) {
    $content = $content.Replace($old, $new)
    Set-Content $file $content -NoNewline
    Write-Host "Done"
} else {
    Write-Host "Not found"
}
