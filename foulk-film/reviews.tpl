      const reviews = {{reviews}};
      const quote = document.getElementById('testiQuote');
      if (!quote || !reviews.length) return;
      const card = quote.closest('article');
      const author = document.getElementById('testiAuthor');
      const course = document.getElementById('testiCourse');
      const counter = document.getElementById('testiCounter');
      const progress = document.getElementById('testiProgress');
      const reduce = matchMedia('(prefers-reduced-motion: reduce)');
      let current = 0, timer, hovered = false, drag = null, animation;

      function schedule() {
        clearTimeout(timer);
        if (!hovered && !drag && reviews.length > 1) timer = setTimeout(() => show(1), 6000);
      }
      function show(step, swipe = false) {
        current = (current + step + reviews.length) % reviews.length;
        const review = reviews[current];
        quote.textContent = review.quote;
        author.textContent = review.author;
        course.textContent = review.course;
        counter.textContent = review.num + ' / ' + review.total;
        progress.style.width = (100 * review.num / review.total) + '%';
        animation?.cancel();
        quote.style.transform = '';
        if (step && !reduce.matches) {
          animation = quote.animate?.([
            {opacity:.25,transform:'translateX(' + (swipe ? step*22 : 0) + 'px)'},
            {opacity:1,transform:'translateX(0)'}
          ], {duration:300,easing:'ease-out'});
        }
        schedule();
      }
      card.addEventListener('pointerenter', e => {
        if (e.pointerType !== 'mouse') return;
        hovered = true;
        clearTimeout(timer);
      });
      card.addEventListener('pointerleave', e => {
        if (e.pointerType !== 'mouse') return;
        hovered = false;
        schedule();
      });
      card.addEventListener('pointerdown', e => {
        if (!e.isPrimary || e.pointerType === 'mouse' || e.target.closest('button') || reviews.length < 2) return;
        clearTimeout(timer);
        animation?.cancel();
        drag = {id:e.pointerId,x:e.clientX,y:e.clientY};
        card.setPointerCapture(e.pointerId);
      });
      card.addEventListener('pointermove', e => {
        if (drag?.id !== e.pointerId || reduce.matches) return;
        const dx = e.clientX - drag.x;
        if (Math.abs(dx) > Math.abs(e.clientY-drag.y) && Math.abs(dx) > 8)
          quote.style.transform = 'translateX(' + Math.max(-18,Math.min(18,dx*.2)) + 'px)';
      });
      function finish(e) {
        if (drag?.id !== e.pointerId) return;
        const dx = e.clientX - drag.x, dy = e.clientY - drag.y;
        drag = null;
        quote.style.transform = '';
        if (e.type === 'pointerup' && Math.abs(dx) >= 40 && Math.abs(dx) > Math.abs(dy)*1.4)
          show(dx < 0 ? 1 : -1, true);
        else schedule();
      }
      for (const event of ['pointerup','pointercancel','lostpointercapture']) card.addEventListener(event,finish);
      document.getElementById('testiNext').addEventListener('click', () => show(1));
      document.getElementById('testiPrev').addEventListener('click', () => show(-1));
      show(0);
