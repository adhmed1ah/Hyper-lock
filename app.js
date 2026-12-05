document.addEventListener("DOMContentLoaded", () => {
  console.log("Hyper Lock started");

  const modules = document.querySelectorAll(".module");

  modules.forEach((module) => {
    module.addEventListener("click", () => {
      const name = module.querySelector("h3")?.textContent;
      if (name) {
        alert(name + " module selected");
      }
    });
  });
});
