      const reviews = {{reviews}};
      const quote = document.getElementById('testiQuote');
      if (!quote || !reviews.length) return;
      const card = quote.closest('article');
      const author = document.getElementById('testiAuthor');
      const course = document.getElementById('testiCourse');
      const counter = document.getElementById('testiCounter');
      const progress = document.getElementById('testiProgress');
      const more = document.createElement('button');
      more.type = 'button';
      more.id = 'testiMore';
      more.textContent = 'اقرأ المزيد';
      more.setAttribute('aria-haspopup','dialog');
      more.setAttribute('aria-controls','testiFull');
      quote.after(more);
      const dialog = document.createElement('dialog');
      dialog.id = 'testiFull';
      dialog.setAttribute('aria-labelledby','testiName');
      dialog.innerHTML = '<header><h2 id="testiName"></h2><button type="button" aria-label="إغلاق" autofocus><svg width="18" height="18" viewBox="0 0 20 20" aria-hidden="true" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"><path d="M4 4l12 12M16 4L4 16"/></svg></button></header><div tabindex="0"><small></small><p></p></div>';
      document.body.append(dialog);
      const mobile = matchMedia('(max-width: 767px)');
      const slot = document.createElement('div');
      slot.className = 'ff-review-slot';
      quote.before(slot);
      slot.append(quote);
      quote.dir = author.dir = course.dir = 'auto';
      dialog.querySelector('p').dir = dialog.querySelector('h2').dir = 'auto';
      let expanded = false;
      function expand(open) {
        expanded = open;
        slot.classList.toggle('expanded',open);
        more.textContent = open ? 'عرض أقل' : 'اقرأ المزيد';
        more.setAttribute('aria-controls',mobile.matches?'testiQuote':'testiFull');
        if(mobile.matches){
          more.setAttribute('aria-expanded',String(open));
          more.removeAttribute('aria-haspopup');
        }else{
          more.removeAttribute('aria-expanded');
          more.setAttribute('aria-haspopup','dialog');
        }
      }
      function measure() {
        if(expanded)return;
        const lines = Math.round(quote.scrollHeight / parseFloat(getComputedStyle(quote).lineHeight));
        quote.classList.toggle('short',lines<5);
        const clipped = quote.scrollHeight > quote.clientHeight + 1;
        more.style.visibility = clipped ? 'visible' : 'hidden';
        more.disabled = !clipped;
      }
      if (window.ResizeObserver) new ResizeObserver(measure).observe(quote);
      else window.addEventListener('resize',measure);
      document.fonts?.ready.then(measure);
      more.addEventListener('click', () => {
        clearTimeout(timer);
        if(mobile.matches){
          expand(!expanded);
          if(!expanded){
            measure();
            if(card.getBoundingClientRect().top<0)card.scrollIntoView({block:'nearest',behavior:'instant'});
            schedule();
          }
          return;
        }
        if (window.innerWidth > document.documentElement.clientWidth)
          document.documentElement.classList.add('ff-review-gutter');
        dialog.querySelector('h2').textContent = author.textContent;
        dialog.querySelector('small').textContent = course.textContent;
        dialog.querySelector('p').textContent = quote.textContent;
        dialog.showModal();
        dialog.querySelector('div').scrollTop = 0;
      });
      dialog.querySelector('button').onclick = () => dialog.close();
      dialog.addEventListener('click',e => {
        if (e.target !== dialog) return;
        const r=dialog.getBoundingClientRect();
        if(e.clientX<r.left||e.clientX>r.right||e.clientY<r.top||e.clientY>r.bottom)dialog.close();
      });
      dialog.addEventListener('close',() => {
        document.documentElement.classList.remove('ff-review-gutter');
        schedule();
      });
      const reduce = matchMedia('(prefers-reduced-motion: reduce)');
      let current = 0, timer, hovered = false, drag = null, animation;

      function schedule() {
        clearTimeout(timer);
        if(expanded)return;
        if (!dialog.open && !hovered && !drag && reviews.length > 1) timer = setTimeout(() => show(1), 6000);
      }
      mobile.addEventListener('change',()=>{
        if(dialog.open)dialog.close();
        expand(false);measure();schedule();
      });
      function show(step, swipe = false) {
        expand(false);
        current = (current + step + reviews.length) % reviews.length;
        const review = reviews[current];
        quote.textContent = review.quote;
        author.textContent = review.author;
        course.textContent = review.course;
        measure();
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
