/* GA4 custom events for SJP TECHNOLOGIES */
(() => {
  const MEASUREMENT_ID = "G-Z1JJD395FD";
  document.addEventListener("click", (event) => {
    const link = event.target.closest("a[href]");
    if (!link || typeof window.gtag !== "function") return;
    const href = link.href || "";
    const appId = link.dataset.appId || "";
    const isDownload = Boolean(appId) || /\.apk(?:$|[?#])/i.test(href) || /\/download\//i.test(href);
    if (isDownload) {
      window.gtag("event", "app_download", {
        app_name: link.dataset.appName || appId || link.textContent.trim().slice(0, 100) || "unknown",
        app_id: appId || "unspecified",
        link_url: href,
        transport_type: "beacon",
        send_to: MEASUREMENT_ID
      });
      return;
    }
    let contactType = "";
    if (href.startsWith("mailto:")) contactType = "email";
    else if (/facebook\.com/i.test(href)) contactType = "facebook";
    else if (/youtube\.com/i.test(href)) contactType = "youtube";
    if (contactType) {
      window.gtag("event", "contact_click", {
        contact_method: contactType,
        link_url: href,
        link_text: link.textContent.trim().slice(0, 100),
        transport_type: "beacon",
        send_to: MEASUREMENT_ID
      });
    }
  }, {capture: true});
})();