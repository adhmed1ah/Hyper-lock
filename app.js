
document.addEventListener("DOMContentLoaded", () => {
  console.log("Hyper Lock started");

  const modules = document.querySelectorAll(".module");

  const moduleDescriptions = {
    "Lock Screen": "Customize your lock screen appearance.",
    "Status Bar": "Customize status bar icons and appearance.",
    "Themes": "Choose your favorite theme.",
    "Clock Style": "Change your clock style.",
    "Control Center": "Customize your control center.",
    "Home Up": "Customize your home screen.",
    "Notifications": "Manage notification appearance.",
    "Navigation": "Customize navigation options.",
    "Sound Assistant": "Explore sound settings.",
    "Battery Guardian": "Explore battery options.",
    "Thermal Guardian": "Monitor device temperature.",
    "App Manager": "Manage your applications.",
    "Widgets": "Explore available widgets.",
    "Privacy": "Explore privacy options.",
    "Game Mode": "Customize your gaming experience.",
    "Performance": "Explore performance options.",
    "File Manager": "Manage your files.",
    "Camera Tools": "Explore camera tools.",
    "Edge Lighting": "Customize edge lighting.",
    "App Customization": "Customize application appearance.",
    "About Hyper Lock": "About the Hyper Lock application."
  };

  modules.forEach((module) => {
    module.style.cursor = "pointer";

    module.addEventListener("click", () => {
      const name = module.querySelector("h3")?.textContent.trim();

      if (!name) return;

      const description =
        moduleDescriptions[name] || "Module selected.";

      const oldPage = document.querySelector(".module-page");
      if (oldPage) oldPage.remove();

      const page = document.createElement("section");
      page.className = "module-page";

      page.innerHTML = `
        <button class="back-button" type="button">← Back</button>
        <h2></h2>
        <p></p>
        <p class="module-message">
          More customization features coming soon.
        </p>
      `;

      page.querySelector("h2").textContent = name;
      page.querySelector("p").textContent = description;

      document.querySelector("main").style.display = "none";
      document.querySelector("footer").style.display = "none";

      document.body.appendChild(page);

      page.querySelector(".back-button").addEventListener("click", () => {
        page.remove();
        document.querySelector("main").style.display = "";
        document.querySelector("footer").style.display = "";
      });

      window.scrollTo(0, 0);
    });
  });
});
