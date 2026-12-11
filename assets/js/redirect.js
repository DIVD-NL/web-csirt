// Used by _layouts/redirect.html. The redirect target is the page's canonical link;
// the meta refresh in the page is the fallback when scripts do not run.
(function () {
	var target = document.querySelector('link[rel="canonical"]');
	if (target) {
		window.location.replace(target.href);
	}
})();
