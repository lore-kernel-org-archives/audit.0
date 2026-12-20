Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787573;
	b=CVHTe8lQpB55/RNpw3qAsaYhXupOAvrYzq/1uMaM32CGxWHdnYYnfzKBW2M0HWMnqWwm
	 e6aMUYILBgQoDb+83gcAYoBBahnzlXZdZAFO7bZrOJAFrEyc227FtKUwiy44Ll1b63ckz
	 TgBPqfSIHlwnv4gJ5M+0uAvzxb8tGFiO5LCY8bhaQ84B3MOeKh/B4lCGOJaNgy8rio4Zl
	 EKKaPPErBz7q2sPVYZWYMXRZuj+XWtpK3+nAzz+cO79IS7YcNT+X9IfsF16Gyqs9Twdii
	 xXRq/yyuA6B4o6N30iAhozl/YFo6lFe1+Y7fGhauv9osSwxoVwWu/KxjfBiJACj7nZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=up1PMOgyDUMHeuB623G7OVqM2nF3/X/foMoWS4eiY/s=;
	b=3Bc2amv4tryrORmjfgJQEWe2Vg7f3FZFkgRW15CaHHzmTkbfE1CWSt20uhbgmmewalXZ
	 PfsRum2jzJE7fxNEteDqCXlRRdwTZwTD/GUCPiuM+trArj9i4rPP55X0TJLgkR3bKqHl+
	 Wnel9rapEMY6U9DTcop4HjufLBt+k2H+a6ezDWalHKGxmYayEg488NOiFrELUgbPcW5IE
	 82elj8HILvh9S1lEd3uz286aN3HWMA5Cc/HE9iseHl6iCKexDiYMUxEePvsbeQeKy1c3M
	 hYfzAP91b/YTwjEZsXDj8eMmjPbygZp3BEwL6tjV8/P3FbqyzN9xzEvdhGXQ6yW4vaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c5CAaFti;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5583606A32F
	for <audit@vger.kernel.org>; Sun, 20 Dec 2026 17:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5583606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c5CAaFti
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so30496715e9.3
        for <audit@vger.kernel.org>; Sun, 20 Dec 2026 09:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787571; x=1798392371; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=up1PMOgyDUMHeuB623G7OVqM2nF3/X/foMoWS4eiY/s=;
        b=c5CAaFtiokWUhNe513KIt2t6o0NyyzYlOnZZvFQcxa6rmgQ36yhRXa0rJxMRpbXbBE
         UopHhOesW6M623mYAP62TykNOQBgttCmsR5c9wRJ7dThNWGo4kdUzuc1KlK3pnec9NNR
         ZuZ4V60QlpgXZb4tniAYNp8EpZkx/sBhqVbXQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787571; x=1798392371;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=up1PMOgyDUMHeuB623G7OVqM2nF3/X/foMoWS4eiY/s=;
        b=vMnRTkCpytOoV7KIiFUzFc9mTJ48qcJ3ndGthrbDnGbItVUI/Q1T+G40merq3UElvX
         b4RQiNygHAQpNVlyk7vKCrq+4L/H/ZTu0vwlv0fKz4n9DEfFSmKn9sh4Vtyznz7BFjPk
         SXyaEEURrZ2BIH5/f4Cxb42xWhV5NfUvdVoOs39rQtYF6jhOeoO93CVyY9YGiBRT1WhR
         5VN04EzMZUuSx8dSoZX1ghWjkI89spPBgWhgKEz/Hi8mpQ+XE4zDZVRvy1LTi3Yg/QX6
         x7OciLTx0PER2iN2xNgU4BViFRdDPIusZHzzX0iHjaAI5sELRB46fUcEOks5UkXar8Fh
         rBOQ==
X-Forwarded-Encrypted: i=1; AL+hErEScKYCzM3cQBHc4how43KGSK1xLIyOn87Y8ytlZQVDs+5j3wlZrcWquhRKexdJxMfahID+Rw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNJaToIWBHtF/nF/gYXPTAGFAOzcM+MDEdLV6Emc3UiXV84duX
	t/WRxp4FCJf+XqymjSMkYF3+4BwgmXgt8yt/SLdn0giPLfMAXuxNJ6Ln+E3cBZz+kQQ=
X-Gm-Gg: AZFdTZcsvLqkAHBJhvYhxf+YJxUwTVC/7qwRLRckvq5vm0uRnkuh9I93i9YpJdollSu
	PHqDp4bNmy+0XLhwjbpd08zZNpHS15YJTX8Xm6MRIORqsh7C6SmuUQ4Q7sJmJLqFXZkkJWjQBtd
	4X++rtldnVEe/TEWHfkGRjMTrszsiVXOw7i5FMMpG1u+rfuk08mfK8pNYluCO/LQKlK4oL2x369
	xNAhKRLmqMyckU44ye59wp/u5+f1t2PeS4wiMWQMGYPH5v+yvCH8OHlJpr+IfXfD5oX1oURRDPn
	ySh10Iiap628oeASkW+Gj2IU6RRFFC4bUKUYWDgnYbyhbuqCGYe3fdrAYBWqn6ZLxZ2d/We+azg
	04Y9nH2zdoRnt28ahTeI8JpmZw81kj8bWVdJp0/0u/1CxYIYglrWdA+FrDbEWnWR+4mNTKUj/fD
	X9FthdSuS87wEDFpfqqyY9p7f4h0C8h9xmY9hV94XwiwDBZnunQ446q7If8azu7Om5DX0l89gyb
	zNutrGp+d45AWaoxf3eStCOGzxN0+Y8lUzvSsT4AEp725jNu3Ehi6q+wwaS9M44SAHCg+d9A+G5
	FLphOHw856MdQlA87smXBQeqLJ78uUFptpgriKF/zEQTjlBXKfMM1FggAwbNTk5KT+A1Vc5+aWB
	wGTOrTUk7XUiOalHx92lq1hwdfBlQkSkz7agVY2Pf8w5Mi1uLu0mWTv2Vr99Xnt+s0N+2pw5Vj2
	ShHHeMshpIyjyMWEOznaUVd/QNyOGk4V7CWlFgf07AiremKFSyoykHdMJzXiOJwPqIN3xk+GJjb
	9A8HFiW3hMQDAq3HFU0iwp3Uv6DUxl82RkygBU5Z9Q=
X-Received: by 2002:a05:600c:8b11:b0:4bd:c003:33a4 with SMTP id 5b1f17b1804b1-4bdc003355amr30266885e9.1.1797787571260;
        Sun, 20 Dec 2026 09:26:11 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm11525492f8f.53.2026.12.20.09.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:26:10 -0800 (PST)
Date: Sun, 20 Dec 2026 09:26:08 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, Paul Moore <paul@paul-moore.com>,
	audit@vger.kernel.org, Kees Cook <kees@kernel.org>,
	Chris Mason <mason@kernel.org>, Willy Tarreau <w@1wt.eu>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Subject: [PATCH RESEND] mm: unify get_cmdline() and /proc/pid/cmdline
Message-ID: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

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
@@ -239,145 +240,19 @@ static int proc_root_link(struct dentry *dentry, struct path *path,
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
@@ -1043,34 +1083,97 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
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

