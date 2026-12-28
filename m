Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426117;
	b=x2ugh8KI0sBVbe4RoJS2fN3JkVPlfEeWVkNnlty3CRXvPMmIyy7GPyzAXFoikge/N/2v
	 OzVHp0lYAGNb79hsWWL+21Y4Oe8fDgCfkRL7S9yHdutMnX090bR97QFnE74aDQ66DdXfk
	 JySfXfbH+VzcNJ5s3W0ooRoojq+LSHqg6hM7w7f99Jyeem4wM4SrH7QLEsA9gcdWtu7Tq
	 iNdkDhGca26hU40kSqsr2GfFwExeTFjnIxufRlUilV82S3SHwGCPZJsUl2bEPERklURva
	 KRaN4k4Q/STj1ONM4sIF5PgfjmqzpgawUZe6T+kxpv5L/KAje0290M0wcNQnHt7V17w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426117;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2vCTw/YLPFKRGEzMB71cXV792XxT/MNHhFE7TDE6NgY=;
	b=P33nXiI1YWyYRDtPkTM+ry/T+zDW9Tnzuq4EQMGClPrYWlWOfXS3cv0ZyWDW1DuVe9/E
	 BqIZrm/YtNgV61KZo+K7XrYvSub5t5SCWWcA6RMK8Yhw0I+dLzPHnBudJEzobs3Kne/t3
	 t/GmnabaglKTJ5W3x7KG9TJnbRv1IQ2o9vKJZAUyHDQxbZhMcXyOc5olieLHjePQoDk2W
	 B7tR/PNsAV82SfEnHlhBgB/S093eZjulGD6Yy1X877TCWRA8nmp4LbgpbmGNg1HBpaAGW
	 qFtfHoPgQa+0pvCv3iZmlUpMg5ZpBbMyXHN2Gz4BrgmK9vWfqC5os4lfxwKR6QdmDvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RmPj96NH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA3D606A683;
	Mon, 28 Dec 2026 02:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RmPj96NH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 848E61F000D9;
	Mon, 28 Dec 2026 02:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798426117;
	bh=2vCTw/YLPFKRGEzMB71cXV792XxT/MNHhFE7TDE6NgY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RmPj96NHdidXORAze+OCZW/5Wa2HKWx71YFdPPSDLOSCQi/Kf5fDk3TqG0+GDY06P
	 N0uMww47AMJrj1WZd/Z3derdWhlKmgkEwjTQPEyXtSE7oRbnkwcyidQq3aFzMFYUYh
	 Jjzb1xTK5rJf43rRB90q5zOugvFIBe0avYCaPzo4=
Date: Sun, 27 Dec 2026 18:48:36 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Chris Down <chris@chrisdown.name>
Cc: sashiko-reviews@lists.linux.dev, "David Hildenbrand (Arm)"
 <david@kernel.org>, "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, Paul
 Moore <paul@paul-moore.com>, audit@vger.kernel.org, Kees Cook
 <kees@kernel.org>, Chris Mason <mason@kernel.org>, Willy Tarreau
 <w@1wt.eu>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Suren Baghdasaryan
 <surenb@google.com>, kernel-team@meta.com
Subject: Re: [PATCH RESEND] mm: unify get_cmdline() and /proc/pid/cmdline
Message-Id: <20261227184836.e804fc7981be007bb8cecd78@linux-foundation.org>
In-Reply-To: <aymEXRYTH6ON-ZuA@chrisdown.name>
References: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
	<sashiko-outbox-282070@kernel.org>
	<aymEXRYTH6ON-ZuA@chrisdown.name>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 19:56:13 +0000 Chris Down <chris@chrisdown.name> wrote:

> sashiko-bot@kernel.org writes:
> >Does routing get_cmdline() through get_mm_cmdline() add avoidable overhead
> >for kernel-buffer callers?
> 
> It does add a one byte read and a page allocation per call, but I don't
> think it's worth a separate path for.
> 
> audit_log_proctitle() caches the title in the audit context until the
> next exec, and kstrdup_quotable_cmdline() is only used for Yama and
> LoadPin's log messages and GPU hang reports. Neither is a path where an
> extra small read and allocation would show up.
> 
> The read at arg_end - 1 is also how /proc decides whether the task has set
> a title, which is the behaviour get_cmdline() is meant to pick up here.
> Copying straight into kvec destinations would bring back a second copy loop
> to keep in sync with /proc, which kind of defeats the point of this entire
> patchset ;-)

Sashiko said another thing:

> When setproctitle() is detected, get_mm_proctitle() also reads a full
> PAGE_SIZE from the remote mm regardless of count.  This hits
> audit_log_proctitle() on every audited execve() even though it only requests
> 128 bytes, and doubles the PAGE_SIZE allocation in kstrdup_quotable_cmdline().

Minor, but easily avoidable?

diff --git a/mm/util.c b/mm/util.c
--- a/mm/util.c
+++ b/mm/util.c
@@ -1027,8 +1027,9 @@ static ssize_t get_mm_proctitle(struct mm_struct *mm,
 	if (!page)
 		return -ENOMEM;

 	ret = 0;
-	got = access_remote_vm(mm, arg_start, page, PAGE_SIZE, FOLL_ANON);
+	got = access_remote_vm(mm, arg_start, page,
+			pos + min_t(size_t, count, PAGE_SIZE - pos), FOLL_ANON);
 	if (got > 0) {
 		int len = strnlen(page, got);


