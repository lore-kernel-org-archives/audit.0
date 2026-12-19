Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797717029;
	b=bqVy1cdqcOZiWqtjs5LVHjKcXrxOVlUAV3brDAsLGpkna8nuWuOgYaIWYSRNFq15R1qi
	 4p324q2+5YTOiy80WNjo4PmLjeLlBeNh/GNF4X1G7dLjhKkJhdC1C2nX6WnZLAqaM+DJH
	 MdCE3UU4+ZnKXBfNvnedqMDd7RlMzDqzMNBocYQwPMFhzYqliC5VW+yC+4xPoktctt+sU
	 FCKGeaBoQQwrmv63aBoVHYOP3b/FIwqJQyW6ibnF/XC4SvjuNrVWsbYZSw+HvRa59lvqE
	 REFp5wuMY15MTfxGyRyry+yxDITS7kEZ9e/i9vkuNzH29ZpPh+lfBdCl4Q/RoSzigpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:User-Agent:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=lnQtmT+Pxa/OXFcq7G3O2rILieiYLIn+d+NntLK7Y9I=;
	b=5R0s6MkHS8Zldizft1VthbsQO58LkrQOvW5A6mk6pFsw5dRXTwZnsDZbb8rHfT7PTQcT
	 Yd9mEBfOcAqxZafUxZu2t57MoMfKX3NVxvR5prdBsTprVy7h/uB6Ja3FdFC4jpoMOcISj
	 4nWi900wkXKZOQ6oUDaohoHk56SfN4f+bVPYQbh5gaGgiEIbMmpApvxcZawUAr6sDtHzG
	 236Ukzyyzr8tW14LO+KYOK++1zhP6x6SPLSlsf6kXjECEsJQo9xu+ROogMBd9AhAFGi4O
	 eR0huNFMTC+BYbDZjUEAn2hNhevChrRelWgouzQCP+sbaU5Q3Hv2QLwOOryOwO0FMRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Uvl79l+z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301B7606A333
	for <audit@vger.kernel.org>; Sat, 19 Dec 2026 21:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301B7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Uvl79l+z
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso29344211fa.0
        for <audit@vger.kernel.org>; Sat, 19 Dec 2026 13:50:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797717027; cv=none;
        d=google.com; s=arc-20260327;
        b=p3xzACcsTAufrUu/GR3r3HrCGQ65RyY18oGEZdOsFASZsUlzAnVnhDngTM4dx3+j9L
         8Igb9GvKtxvOXPSoB70P527eU+4sZWUhw/ktc6lr5JZ75RnOU7XbF3uQmN+cudC3161t
         m6dAg0XGeblYUXB63ScL8O6R2XTK/3yW0NCubhvRIBmkNIjLLTq7SNuA7ptAx7CpSxa8
         K0LHF3THWjS9BW/NxlXM82NJ3gGyCt4Y74ISJGQik1XCMxOiuzG5lfW7icaZb0ZIkuEl
         UlbHQMpk3Tl3p4T3+OEo7xmszYU0opf95nKYuNmetGAiGXAwGEZpEac9LSd6EgtOMn1x
         +B0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:user-agent:mime-version:from
         :dkim-signature;
        bh=lnQtmT+Pxa/OXFcq7G3O2rILieiYLIn+d+NntLK7Y9I=;
        fh=sXiAD0JO80mMF9nl1SKSZZmJ6YGIciSDkdxx9gCB4iQ=;
        b=E/CQ/lpwM7nUZFF20DGfCEnJ4ppM2xLfWLvOp00lEAlE4Q1M/bGbc3WFhFPbiEYMwH
         h4FedXzjqri0tbxCHiB9ujVZ1ikJhSsRgKJMyHSPxQgBVTk+DBSzBzjontD/szCXg/bu
         UDhwDnCaqadrn5OBwcfjLKVC2MeQK909WmwQM8QUmNkh1/gWkOrnTEvvYkhqZefTTTFO
         ktaBNC0YLjCbSLwVLGxhRw81QYroisGsxmsgT1dIZWZWNMhKE6DDiXEBgSEhyZ0nExDk
         DmAk794voZ25nwrUDx0LzZyeV3exu3YlMeERTPFMDUQVbUJ76+IeaqU5yGc4QMowtOGt
         eu+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797717027; x=1798321827; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:user-agent:mime-version
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lnQtmT+Pxa/OXFcq7G3O2rILieiYLIn+d+NntLK7Y9I=;
        b=Uvl79l+zrFZCDOsnjwDPQkGo+Ju3UyZ03+XKHeptexs1QsuHuYSO4NoB1nwDhG6ZBR
         tWXPhM84uYOjqOZGsb1BuE2mXm4rh/YTBgrdVBtvSDWejbVlHJiLfBOmjix8xbDkVrtb
         oEnwQvfDp910OPgasMxjilm2ebfg9C7+Bm+A0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717027; x=1798321827;
        h=content-type:cc:to:subject:message-id:date:user-agent:mime-version
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lnQtmT+Pxa/OXFcq7G3O2rILieiYLIn+d+NntLK7Y9I=;
        b=uF/LEeuozMHH1wKh/Gdw838G+uR4RdCrWAQEbux24V1Ooz/m752ArfjOjbKl6GL3fI
         B5Qln61Yded/ZY07E6roIa77AaIPxETe9xSoJPZZ0vKL0fjeBxkKmZSJ+StHsYevTrY9
         fqSO3xjBDShDDEtvGNdje4GuPk40GrqEUJl5EX+6/OVbBWQvGQJeykGtdd4hmje44n5Q
         kvOmKZ+gYXg0/mmSdz4DA7q9PyxnWpagVGSHLjQFaBgow1z6J0ebplLOR30sgjWdB1FT
         YJtjf5CvoqTdvqwTcoj3+GdFOQqHnlFOLUmtBIkBBpX8OmdNJvKC0/LsXUzjtgJxGngd
         ovgQ==
X-Forwarded-Encrypted: i=1; AL+hErHKjzT2XHxLneAHwfweH98MBA3sl3Sg9eRs+zgBoosmdrOT1EbaI9MPXfJP2bZ/5wvWQls/Qw==@vger.kernel.org
X-Gm-Message-State: AB4q+uErbbdWrkVdHbeNhAgmX+MCw/jt5QPUHVHje7ppPSpcxaFXSJl7
	9BEhkiB+y0cT48cmH8LR08fL1ySkIX7LtqmgB0yLN73N53vj3M3wOmpIsFWRe6SquYCy5TzxQe9
	HZWRXHJ1tYyL+9VxNKY1BcRsWzlKm/VQvjyYFJXO5gA==
X-Gm-Gg: AZFdTZdyOdGtQt4fFxIxCou5Fl5p3OlpD/dLPxioivdFcOLLAj5pICDl/WWBQRUpHff
	AEu2OhVOD0sVMtoKeS+7bLzMciZLwJR7noQg0qMh0WfUG+sJxpx1N4gprA4OZqDZ+DXS2Lx8mPk
	xUEr/4I8tqLiG/q/AQdFckhcoaLhh85gt/Mthr0wdpYYYF9vLGecmBiYSuRd3V8pnCyLTFz10UL
	OBdPmXpNZpXgK5NBhD1UQ/3gwWV16Ix18ijsSWX03aFn8xHJz1KswcPHsKmkrqqqvCt8/bDZpHt
	dfHTBzc8x+nFKyD1AxtOPb0buAJfeGJx8xQa6yDSgMuMEW7R24TmGmv4/b4hSD5rX0U91kohRq0
	hCYfxGNGtGHqg6re3U88cy+wNUJgp/T3kOcP3KP7dha4oSI2Jv3GB99PjEFYcCyEGexHCGy9PJz
	xvMSx9Zmfnd5yuVVZURyHtD0EE+cPwKRkken/YCmYIE/CRfIc1259puYfVVxbivyzwuw669+8UF
	Kt0/3Y1zIIeGqrVndfUU33OXqZdQq0QWuhSknPC7o23k67P+P12IFWqn0vocfAp5xbVdVOyvJ6V
	a0yZ9aMeLDM=
X-Received: by 2002:a05:651c:a119:20b0:3b5:961c:7fc0 with SMTP id
 38308e7fff4ca-3be7e038916mr2808511fa.24.1797717025909; Sat, 19 Dec 2026
 13:50:25 -0800 (PST)
Received: from 559007607726 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 15:50:24 -0600
From: Chris Down <chris@chrisdown.name>
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
Date: Sat, 19 Dec 2026 15:50:24 -0600
X-Gm-Features: Aa3M54oCopxraX-XeMkhxyFHWJ3xQYfhJKqyNwYQ6Gj70JOsWU5P8sZP6qhKxvs
Message-ID: <CALKnwvE_aZmP0jv60aLU1nU55CWOpM82Z5rftnre3vyV3ro6LQ@mail.gmail.com>
Subject: [PATCH] mm: unify get_cmdline() and /proc/pid/cmdline
To: Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Paul Moore <paul@paul-moore.com>, audit@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	Chris Mason <mason@kernel.org>, Willy Tarreau <w@1wt.eu>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"

get_cmdline() and /proc/pid/cmdline each have their own code with its
own nuances, despite largely doing the same job.

Unfortunately this has caused some divergences over the years. For
example, /proc dropped FOLL_FORCE in 2016 and started passing FOLL_ANON
in 2018, but get_cmdline() didn't catch up to that until recently. The
two have also come to disagree about tasks that overwrite their
arguments, as setproctitle() does.

In terms of archaeology, commit 21a6457a79a0 ("proc: Update get
proc_pid_cmdline() to use mm.h helpers") made /proc call get_cmdline(),
but get_cmdline() can only fill one buffer from the start of the
arguments, so commit c2c0bb44620d ("proc: fix PAGE_SIZE limit of
/proc/$PID/cmdline") gave /proc a reader of its own.

Let's move /proc's get_mm_cmdline() to mm/util.c and have it copy to an
iov_iter instead of a user buffer. /proc/pid/cmdline itself doesn't
change.

Here is a list of get_cmdline() changes made to match it up with /proc:

- Before it would treat a task as having used setproctitle() when the
  last byte it read wasn't NUL if the arguments were shorter than the
  buffer. Now it looks at the last byte of the arguments as /proc does.
- Before it would append the environment to a title wherever the
  environment was. Now it only reads on if the environment starts
  immediately after the arguments.
- Before it would leave the NUL out of the length it returned for a
  title. Now it counts the NUL, as it always has for ordinary arguments.
  Both of its callers trim trailing NULs.
- Before it would look the mm up again in access_process_vm(), so an
  exec in between could perhaps have it read the new mm at the old
  addresses. Now it uses one mm throughout.
- Before it would read the arguments once exec had set arg_end. Now it
  waits for env_end as /proc does.
- Before it would truncate the argument length to 32 bits, now it does
  not.

get_cmdline() also reads through a bounce page now as /proc does, and
returns 0 if it can't allocate one. Both of its callers allocate with
GFP_KERNEL right before they call it so that seems fine.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
v2 at https://lore.kernel.org/r/4e25716adf168f4c59dc0ef1d2caa889f1b4e1a2.1796349991.git.chris@chrisdown.name

v3:

- Send independently since the other two were merged
- More comprehensively list the changes (David)

This is based on mm/core's for-next, since it needs "mm/util: don't let
get_cmdline() stall on file-backed arguments" and "mm/util: drop
FOLL_FORCE from get_cmdline()" from core-7.5.misc, which mainline doesn't
have yet.

 fs/proc/base.c     | 133 ++--------------------------------
 include/linux/mm.h |   3 +
 mm/util.c          | 173 ++++++++++++++++++++++++++++++++++++---------
 3 files changed, 145 insertions(+), 164 deletions(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index 7685660c3624..eb1adc0ec8a4 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -49,6 +49,7 @@
  */

 #include <linux/uaccess.h>
+#include <linux/uio.h>

 #include <linux/errno.h>
 #include <linux/time.h>
@@ -239,145 +240,19 @@ static int proc_root_link(struct dentry
*dentry, struct path *path,
 	return get_task_root(task, path);
 }

-/*
- * If the user used setproctitle(), we just get the string from
- * user space at arg_start, and limit it to a maximum of one page.
- */
-static ssize_t get_mm_proctitle(struct mm_struct *mm, char __user *buf,
-				size_t count, unsigned long pos,
-				unsigned long arg_start)
-{
-	char *page;
-	int ret, got;
-
-	if (pos >= PAGE_SIZE)
-		return 0;
-
-	page = kmalloc(PAGE_SIZE, GFP_KERNEL);
-	if (!page)
-		return -ENOMEM;
-
-	ret = 0;
-	got = access_remote_vm(mm, arg_start, page, PAGE_SIZE, FOLL_ANON);
-	if (got > 0) {
-		int len = strnlen(page, got);
-
-		/* Include the NUL character if it was found */
-		if (len < got)
-			len++;
-
-		if (len > pos) {
-			len -= pos;
-			if (len > count)
-				len = count;
-			len -= copy_to_user(buf, page+pos, len);
-			if (!len)
-				len = -EFAULT;
-			ret = len;
-		}
-	}
-	kfree(page);
-	return ret;
-}
-
-static ssize_t get_mm_cmdline(struct mm_struct *mm, char __user *buf,
-			      size_t count, loff_t *ppos)
-{
-	unsigned long arg_start, arg_end, env_start, env_end;
-	unsigned long pos, len;
-	char *page, c;
-
-	/* Check if process spawned far enough to have cmdline. */
-	if (!mm->env_end)
-		return 0;
-
-	spin_lock(&mm->arg_lock);
-	arg_start = mm->arg_start;
-	arg_end = mm->arg_end;
-	env_start = mm->env_start;
-	env_end = mm->env_end;
-	spin_unlock(&mm->arg_lock);
-
-	if (arg_start >= arg_end)
-		return 0;
-
-	/*
-	 * We allow setproctitle() to overwrite the argument
-	 * strings, and overflow past the original end. But
-	 * only when it overflows into the environment area.
-	 */
-	if (env_start != arg_end || env_end < env_start)
-		env_start = env_end = arg_end;
-	len = env_end - arg_start;
-
-	/* We're not going to care if "*ppos" has high bits set */
-	pos = *ppos;
-	if (pos >= len)
-		return 0;
-	if (count > len - pos)
-		count = len - pos;
-	if (!count)
-		return 0;
-
-	/*
-	 * Magical special case: if the argv[] end byte is not
-	 * zero, the user has overwritten it with setproctitle(3).
-	 *
-	 * Possible future enhancement: do this only once when
-	 * pos is 0, and set a flag in the 'struct file'.
-	 */
-	if (access_remote_vm(mm, arg_end-1, &c, 1, FOLL_ANON) == 1 && c)
-		return get_mm_proctitle(mm, buf, count, pos, arg_start);
-
-	/*
-	 * For the non-setproctitle() case we limit things strictly
-	 * to the [arg_start, arg_end[ range.
-	 */
-	pos += arg_start;
-	if (pos < arg_start || pos >= arg_end)
-		return 0;
-	if (count > arg_end - pos)
-		count = arg_end - pos;
-
-	page = kmalloc(PAGE_SIZE, GFP_KERNEL);
-	if (!page)
-		return -ENOMEM;
-
-	len = 0;
-	while (count) {
-		int got;
-		size_t size = min_t(size_t, PAGE_SIZE, count);
-
-		got = access_remote_vm(mm, pos, page, size, FOLL_ANON);
-		if (got <= 0)
-			break;
-		got -= copy_to_user(buf, page, got);
-		if (unlikely(!got)) {
-			if (!len)
-				len = -EFAULT;
-			break;
-		}
-		pos += got;
-		buf += got;
-		len += got;
-		count -= got;
-	}
-
-	kfree(page);
-	return len;
-}
-
 static ssize_t get_task_cmdline(struct task_struct *tsk, char __user *buf,
 				size_t count, loff_t *pos)
 {
 	struct mm_struct *mm;
+	struct iov_iter to;
 	ssize_t ret;

 	mm = get_task_mm(tsk);
 	if (!mm)
 		return 0;

-	ret = get_mm_cmdline(mm, buf, count, pos);
+	iov_iter_ubuf(&to, ITER_DEST, buf, count);
+	ret = get_mm_cmdline(mm, &to, *pos);
 	mmput(mm);
 	return ret;
 }
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 3826e51b1bc5..74a4d6123d02 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3621,6 +3621,9 @@ bool folio_mark_dirty_lock(struct folio *folio);
 bool set_page_dirty(struct page *page);
 int set_page_dirty_lock(struct page *page);

+struct iov_iter;
+ssize_t get_mm_cmdline(struct mm_struct *mm, struct iov_iter *to,
+		       unsigned long pos);
 int get_cmdline(struct task_struct *task, char *buffer, int buflen);

 /*
diff --git a/mm/util.c b/mm/util.c
index 8073af6708fb..61f68cc2a7d5 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -28,6 +28,7 @@
 #include <linux/page_idle.h>

 #include <linux/uaccess.h>
+#include <linux/uio.h>

 #include <kunit/visibility.h>

@@ -1015,26 +1016,65 @@ error:
 	return -ENOMEM;
 }

+static ssize_t get_mm_proctitle(struct mm_struct *mm, struct iov_iter *to,
+				size_t count, unsigned long pos,
+				unsigned long arg_start)
+{
+	char *page;
+	int ret, got;
+
+	if (pos >= PAGE_SIZE)
+		return 0;
+
+	page = kmalloc(PAGE_SIZE, GFP_KERNEL);
+	if (!page)
+		return -ENOMEM;
+
+	ret = 0;
+	got = access_remote_vm(mm, arg_start, page, PAGE_SIZE, FOLL_ANON);
+	if (got > 0) {
+		int len = strnlen(page, got);
+
+		if (len < got)
+			len++;
+
+		if (len > pos) {
+			len -= pos;
+			if (len > count)
+				len = count;
+			len = copy_to_iter(page + pos, len, to);
+			if (!len)
+				len = -EFAULT;
+			ret = len;
+		}
+	}
+	kfree(page);
+	return ret;
+}
+
 /**
- * get_cmdline() - copy the cmdline value to a buffer.
- * @task:     the task whose cmdline value to copy.
- * @buffer:   the buffer to copy to.
- * @buflen:   the length of the buffer. Larger cmdline values are truncated
- *            to this length.
+ * get_mm_cmdline() - read the command line of an mm.
+ * @mm:  the mm whose command line to read.
+ * @to:  where to copy it to.
+ * @pos: the offset in the command line to start reading at.
  *
- * Return: the size of the cmdline field copied. Note that the copy does
- * not guarantee an ending NULL byte.
+ * This is what /proc/pid/cmdline shows. The caller must hold an mm_users
+ * reference on @mm, as from get_task_mm().
+ *
+ * Return: the number of bytes copied, 0 at the end of the command line,
+ * or a negative error code if nothing was copied.
  */
-int get_cmdline(struct task_struct *task, char *buffer, int buflen)
+ssize_t get_mm_cmdline(struct mm_struct *mm, struct iov_iter *to,
+		       unsigned long pos)
 {
-	int res = 0;
-	unsigned int len;
-	struct mm_struct *mm = get_task_mm(task);
 	unsigned long arg_start, arg_end, env_start, env_end;
-	if (!mm)
-		goto out;
-	if (!mm->arg_end)
-		goto out_mm;	/* Shh! No looking before we're done */
+	size_t count = iov_iter_count(to);
+	unsigned long len;
+	char *page, c;
+
+	/* Check if process spawned far enough to have cmdline. */
+	if (!mm->env_end)
+		return 0;

 	spin_lock(&mm->arg_lock);
 	arg_start = mm->arg_start;
@@ -1043,34 +1083,97 @@ int get_cmdline(struct task_struct *task, char
*buffer, int buflen)
 	env_end = mm->env_end;
 	spin_unlock(&mm->arg_lock);

-	len = arg_end - arg_start;
+	if (arg_start >= arg_end)
+		return 0;

-	if (len > buflen)
-		len = buflen;
+	/*
+	 * We allow setproctitle() to overwrite the argument
+	 * strings, and overflow past the original end. But
+	 * only when it overflows into the environment area.
+	 */
+	if (env_start != arg_end || env_end < env_start)
+		env_start = env_end = arg_end;
+	len = env_end - arg_start;

-	res = access_process_vm(task, arg_start, buffer, len, FOLL_ANON);
+	if (pos >= len)
+		return 0;
+	if (count > len - pos)
+		count = len - pos;
+	if (!count)
+		return 0;

 	/*
-	 * If the nul at the end of args has been overwritten, then
-	 * assume application is using setproctitle(3).
+	 * Magical special case: if the argv[] end byte is not
+	 * zero, the user has overwritten it with setproctitle(3).
 	 */
-	if (res > 0 && buffer[res-1] != '\0' && len < buflen) {
-		len = strnlen(buffer, res);
-		if (len < res) {
-			res = len;
-		} else {
-			len = env_end - env_start;
-			if (len > buflen - res)
-				len = buflen - res;
-			res += access_process_vm(task, env_start,
-						 buffer + res, len, FOLL_ANON);
-			res = strnlen(buffer, res);
+	if (access_remote_vm(mm, arg_end-1, &c, 1, FOLL_ANON) == 1 && c)
+		return get_mm_proctitle(mm, to, count, pos, arg_start);
+
+	/*
+	 * For the non-setproctitle() case we limit things strictly
+	 * to the [arg_start, arg_end[ range.
+	 */
+	pos += arg_start;
+	if (pos < arg_start || pos >= arg_end)
+		return 0;
+	if (count > arg_end - pos)
+		count = arg_end - pos;
+
+	page = kmalloc(PAGE_SIZE, GFP_KERNEL);
+	if (!page)
+		return -ENOMEM;
+
+	len = 0;
+	while (count) {
+		int got;
+		size_t size = min_t(size_t, PAGE_SIZE, count);
+
+		got = access_remote_vm(mm, pos, page, size, FOLL_ANON);
+		if (got <= 0)
+			break;
+		got = copy_to_iter(page, got, to);
+		if (unlikely(!got)) {
+			if (!len)
+				len = -EFAULT;
+			break;
 		}
+		pos += got;
+		len += got;
+		count -= got;
 	}
-out_mm:
+
+	kfree(page);
+	return len;
+}
+
+/**
+ * get_cmdline() - copy the cmdline value to a buffer.
+ * @task:     the task whose cmdline value to copy.
+ * @buffer:   the buffer to copy to.
+ * @buflen:   the length of the buffer. Larger cmdline values are truncated
+ *            to this length.
+ *
+ * This copies the start of what /proc/pid/cmdline shows for @task.
+ *
+ * Return: the size of the cmdline field copied. Note that the copy does
+ * not guarantee an ending NULL byte.
+ */
+int get_cmdline(struct task_struct *task, char *buffer, int buflen)
+{
+	struct kvec kvec = { .iov_base = buffer, .iov_len = buflen };
+	struct mm_struct *mm;
+	struct iov_iter to;
+	ssize_t res;
+
+	mm = get_task_mm(task);
+	if (!mm)
+		return 0;
+
+	iov_iter_kvec(&to, ITER_DEST, &kvec, 1, buflen);
+	res = get_mm_cmdline(mm, &to, 0);
 	mmput(mm);
-out:
-	return res;
+
+	return res > 0 ? res : 0;
 }

 /**

base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
-- 
2.56.1
