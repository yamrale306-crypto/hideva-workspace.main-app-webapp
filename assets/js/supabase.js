"use strict";

(function () {
  var config = window.SUPABASE_CONFIG || {};
  var supabaseUrl = config.url || "";
  var supabaseAnonKey = config.anonKey || "";

  if (!supabaseUrl || !supabaseAnonKey || supabaseUrl.indexOf("your-project-id") !== -1) {
    console.warn(
      "hiDeva Supabase: Missing configuration. Copy assets/js/config.example.js to assets/js/config.js and set your project URL and anon key."
    );
    return;
  }

  var client = window.supabase.createClient(supabaseUrl, supabaseAnonKey, {
    auth: {
      autoRefreshToken: true,
      persistSession: true,
    },
  });

  window.hiDeva = window.hiDeva || {};

  window.hiDeva.supabase = client;

  window.hiDeva.auth = {
    signUp: function (email, password, name) {
      return client.auth.signUp({
        email: email,
        password: password,
        options: { data: { full_name: name } },
      });
    },

    signIn: function (email, password) {
      return client.auth.signInWithPassword({
        email: email,
        password: password,
      });
    },

    signOut: function () {
      return client.auth.signOut();
    },

    resetPassword: function (email) {
      return client.auth.resetPasswordForEmail(email, {
        redirectTo: window.location.origin + "/html/login.html",
      });
    },

    getUser: function () {
      return client.auth.getUser();
    },

    getSession: function () {
      return client.auth.getSession();
    },

    onAuthChange: function (callback) {
      return client.auth.onAuthStateChange(callback);
    },
  };

  window.hiDeva.db = {
    users: {
      list: function () {
        return client
          .from("app_users")
          .select("*")
          .order("created_at", { ascending: false });
      },
      get: function (id) {
        return client.from("app_users").select("*").eq("id", id).single();
      },
      create: function (data) {
        return client.from("app_users").insert([data]).select();
      },
      update: function (id, data) {
        return client.from("app_users").update(data).eq("id", id).select();
      },
      remove: function (id) {
        return client.from("app_users").delete().eq("id", id);
      },
    },

    agents: {
      list: function () {
        return client
          .from("agents")
          .select("*")
          .order("created_at", { ascending: false });
      },
      create: function (data) {
        return client.from("agents").insert([data]).select();
      },
    },

    contacts: {
      create: function (data) {
        return client.from("contacts").insert([data]).select();
      },
    },

    waitlist: {
      list: function () {
        return client
          .from("waitlist")
          .select("*")
          .order("created_at", { ascending: false });
      },
      create: function (data) {
        return client.from("waitlist").insert([data]).select();
      },
    },

    settings: {
      get: function () {
        return client.from("settings").select("*").maybeSingle();
      },
      upsert: function (data) {
        return client.from("settings").upsert([data]).select();
      },
    },
  };

  var publicPaths = [
    "login",
    "register",
    "forgot-password",
    "contact",
    "index",
    "privacy",
    "terms",
    "security",
    "faq",
    "404",
    "500",
  ];
  var currentPage = window.location.pathname.split("/").pop().replace(/\.html$/, "");

  if (publicPaths.indexOf(currentPage) === -1) {
    var bodyEl = document.body;

    // Inject auth overlay if not present
    if (bodyEl && !document.querySelector(".auth-overlay")) {
      var overlay = document.createElement("div");
      overlay.className = "auth-overlay";
      overlay.innerHTML = '<div style="text-align:center"><div class="spinner"></div><div class="spinner-label">Checking session...</div></div>';
      bodyEl.appendChild(overlay);
    }

    if (bodyEl) bodyEl.classList.add("auth-checking");

    var authTimeout = setTimeout(function () {
      if (bodyEl) bodyEl.classList.remove("auth-checking");
      console.error("hiDeva Auth: Session check timed out. Redirecting to login.");
      window.location.href = "login.html";
    }, 10000);

    client.auth.getSession().then(function (result) {
      clearTimeout(authTimeout);
      var session = result.data ? result.data.session : null;
      if (bodyEl) bodyEl.classList.remove("auth-checking");
      if (!session) {
        window.location.href = "login.html";
      }
    }).catch(function (error) {
      clearTimeout(authTimeout);
      if (bodyEl) bodyEl.classList.remove("auth-checking");
      console.error("hiDeva Auth: Session check failed.", error);
      window.location.href = "login.html";
    });
  }

  document.addEventListener("click", function (e) {
    var target = e.target.closest("[data-action='signout']");
    if (target) {
      e.preventDefault();
      window.hiDeva.auth.signOut().then(function () {
        window.location.href = "login.html";
      });
    }
  });
})();
