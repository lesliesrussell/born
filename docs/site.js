// born-bw5
{
  const all = (s, r = document) => [...r.querySelectorAll(s)];

  // Colours shell code: comments, strings, then words of the language.
  const words = /^(if|then|elif|else|fi|for|while|until|do|done|case|esac|in|function|select|time|set|shopt|local|declare|export|complete|compgen|fc|trap|mapfile|read|printf|source)$/;
  for (const code of all('pre[data-sh]')) {
    const parts = code.textContent.split(/((?<=^|\s)#.*$|"(?:\\.|\$\([^)]*\)|[^"\\])*"|'[^']*'|(?<![\w$./-])[a-z]+(?![\w=./-]))/m);
    code.replaceChildren(...parts.flatMap((t, i) => {
      if (!t) return [];
      const kind = i % 2 === 0 ? '' : t[0] === '#' ? 'c' : /['"]/.test(t[0]) ? 's' : words.test(t) ? 'k' : '';
      if (!kind) return [t];
      const e = document.createElement('span');
      e.className = kind;
      e.textContent = t;
      return [e];
    }));
  }

  for (const box of all('.box[data-copy]')) {
    const b = document.createElement('button');
    b.className = 'copy';
    b.type = 'button';
    b.textContent = 'copy';
    b.onclick = async () => {
      try {
        await navigator.clipboard.writeText(box.querySelector('pre').textContent.trim() + '\n');
        b.textContent = 'copied';
      } catch { b.textContent = 'select the text to copy it'; }
      setTimeout(() => { b.textContent = 'copy'; }, 1600);
    };
    box.append(b);
  }

  // Without this script every panel shows, one after the other.
  for (const group of all('[data-tabs]')) {
    const panels = all(':scope > [data-tab]', group);
    const bar = document.createElement('div');
    bar.className = 'tabs';
    bar.setAttribute('role', 'tablist');
    bar.setAttribute('aria-label', group.dataset.tabs);
    const pick = (n) => {
      panels.forEach((p, i) => { p.hidden = i !== n; });
      all('button', bar).forEach((b, i) => { b.setAttribute('aria-selected', i === n); b.tabIndex = i === n ? 0 : -1; });
    };
    panels.forEach((p, i) => {
      const b = document.createElement('button');
      b.type = 'button';
      b.id = `${group.id}-tab-${i}`;
      b.setAttribute('role', 'tab');
      b.textContent = p.dataset.tab;
      b.onclick = () => pick(i);
      p.setAttribute('role', 'tabpanel');
      p.setAttribute('aria-labelledby', b.id);
      bar.append(b);
    });
    bar.onkeydown = (ev) => {
      const step = { ArrowRight: 1, ArrowLeft: -1 }[ev.key];
      if (!step) return;
      const n = (panels.findIndex((p) => !p.hidden) + step + panels.length) % panels.length;
      pick(n);
      bar.children[n].focus();
    };
    group.prepend(bar);
    pick(0);
  }

  // Plays the two terminals from the start: each line marked with a step appears in turn.
  for (const b of all('[data-replay]')) {
    b.hidden = false;
    let timer = 0;
    const lines = all('[data-at]', document.getElementById(b.dataset.replay));
    const show = (n) => lines.forEach((l) => {
      const [from, to = 99] = l.dataset.at.split('-').map(Number);
      l.hidden = n < from || n > to;
    });
    show(9);
    b.onclick = () => {
      clearInterval(timer);
      let n = 0;
      show(0);
      timer = setInterval(() => { show(++n); if (n > 4) clearInterval(timer); }, 1100);
    };
  }

  const toc = all('.toc a');
  if (toc.length) {
    const seen = new IntersectionObserver((es) => {
      for (const e of es) if (e.isIntersecting) toc.forEach((a) => {
        if (a.hash === `#${e.target.id}`) a.setAttribute('aria-current', 'true'); else a.removeAttribute('aria-current');
      });
    }, { rootMargin: '0px 0px -75% 0px' });
    all('.doc section').forEach((s) => seen.observe(s));
  }
}
