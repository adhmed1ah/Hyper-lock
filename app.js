
document.addEventListener("DOMContentLoaded", function () {
  const main = document.querySelector("main");
  const footer = document.querySelector("footer");

  if (!main) {
    alert("Error: Main section not found!");
    return;
  }

  const modules = document.querySelectorAll(".module");

  modules.forEach(function (module) {
    module.addEventListener("click", function () {
      const heading = module.querySelector("h3");
      if (!heading) return;

      const name = heading.textContent.trim();

      const oldPage = document.querySelector(".module-page");
      if (oldPage) oldPage.remove();

      const page = document.createElement("section");
      page.className = "module-page";

      const back = document.createElement("button");
      back.className = "back-button";
      back.textContent = "← Back";

      const title = document.createElement("h2");
      title.textContent = name;

      const description = document.createElement("p");
      description.textContent = "Customize your Xiaomi device with Hyper Lock.";

      const message = document.createElement("p");
      message.className = "module-message";
      message.textContent = "More features coming soon.";

      page.append(back, title, description, message);

      main.style.display = "none";
      if (footer) footer.style.display = "none";

      document.body.appendChild(page);

      back.addEventListener("click", function () {
        page.remove();
        main.style.display = "";
        if (footer) footer.style.display = "";
        window.scrollTo(0, 0);
      });

      window.scrollTo(0, 0);
    });
  });
});
