Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874196;
	b=DWvgc4OQLRkrUXlu1CqviTFEBBGVmb+0Cip7+tJsWIW6gIvSgtVHO9KRBDo8OI2k82vb
	 S9YiRrRoYnYtHhL0+Ax6oR5iUtDPY5fUgEuiFJUpP3+hpTcP4LW/BGRIrqwDmUYxaMLk4
	 d6Xjk7G1dtQPtE+RmHwChvKkvXFE4iu8eg3Dl4p1SrhKfmOyLF+ya/e9XnCuiSpneo69Y
	 vNZsbzLzsntEiX884L+POIEW3Wx5Wwi3hL1UKmOtN3Li9U5vbkJPlKG/5HOc6ghIgk/Kw
	 iddBHrv5qA61QYv0q2yWF4EJvztF3oU3fNGKVc+vfLV5rBd0owtlEsZ5jhAkFuz/pBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=445LGeMmS8815ECAYcqTar9IP9xpakgW1a4c656JyKA=;
	b=5TRofxu4mHBjrdzJCXsrKQQQ7llnGX4KaP5WQm0iyTdRVd6CFdSldlaCaWXHvVHVjPoF
	 zElIx3wO0vzjMIIZ3GN14MdR2qPQZvyQ2CucPUTsq937WYmnYwZBsRLICx4A22np9+S4V
	 2o5p6XVqIvJv5XCoFRHbbWWRGlUcHLvEb3Y7VZ8hmLzfoUwsZrwvuFqrpmuRWojwBYFIl
	 sr8iaDjRtjk6k3wBRfdA6wYm9Urth7qdWH+CT64aqwinoYuq/wJQMny168f++G40Y8I+C
	 +6f5zynDErHhEnjLMmHZBuFjGVP0fpe8vsZ2ySpZ4iWqVb78+Zw0/aCmODLckl9KBlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpiFz3KQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D2760F4405
	for <audit@vger.kernel.org>; Mon, 21 Dec 2026 17:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpiFz3KQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C4001F000DD;
	Mon, 21 Dec 2026 17:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874195;
	bh=445LGeMmS8815ECAYcqTar9IP9xpakgW1a4c656JyKA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VpiFz3KQ1myWHKxrRugJ12rsKj6OdWWWk0sAfIZJfVJMRk1hVfMsLp9RDiUM/Pcxh
	 KJTfOXznslX3+5zKkSRp8QEHe1mCmm0hAH1cFp1Cnpoj8bF3CNkZCu87d3HS3ZDIYM
	 O5mXjWMiX9oNnTC+XgVfrqiu42DjwwYoeiNi+/pFGl7bsCzvJzC8M+SGoAkkCJ1V7p
	 AfiKcnFvQLserLV2hSXwXA44PSH9PgS+vS1dKGuefewBZxyZbH3pboV0N4Lxc6kxpm
	 02gRYjiFqTvSR/SAg4XPfQKT9wSphLX7CXQFa8oq1gDV+ToWR5nqvCWgkkMZXg83Vp
	 3f2c85+oIZIsg==
Message-ID: <sashiko-outbox-282070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] mm: unify get_cmdline() and /proc/pid/cmdline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>
Cc: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>,
 =?utf-8?b?Vmxhc3RpbWlsIEJhYmthIChTVVNFKQ==?= <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, linux-mm@kvack.org, "Paul
 Moore" <paul@paul-moore.com>, audit@vger.kernel.org, "Kees Cook" <kees@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Willy Tarreau" <w@1wt.eu>, =?utf-8?b?TG9y?=
 =?utf-8?b?ZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, kernel-team@meta.com
In-Reply-To: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
References: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 17:29:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: get_cmdline() adds extra GUP round-trip and PAGE_SIZE bounce
  allocation
--

commit 38f066e34c4710b171eba300cdccd9a937dd5c3a
Author: Chris Down <chris@chrisdown.name>

mm: unify get_cmdline() and /proc/pid/cmdline

This commit moves /proc/pid/cmdline's get_mm_cmdline() helper into mm/util.=
c,
adapts it to write into an iov_iter, and reimplements get_cmdline() on top =
of
it.

> diff --git a/mm/util.c b/mm/util.c
> index 8073af6708fbc..61f68cc2a7d58 100644
> --- a/mm/util.c
> +++ b/mm/util.c

[ ... ]

> @@ -1043,34 +1083,97 @@ int get_cmdline(struct task_struct *task, char *b=
uffer, int buflen)

[ ... ]

> +	if (access_remote_vm(mm, arg_end-1, &c, 1, FOLL_ANON) =3D=3D 1 && c)
> +		return get_mm_proctitle(mm, to, count, pos, arg_start);

[ ... ]

> +	page =3D kmalloc(PAGE_SIZE, GFP_KERNEL);
> +	if (!page)
> +		return -ENOMEM;

[ ... ]

> +int get_cmdline(struct task_struct *task, char *buffer, int buflen)
> +{
> +	struct kvec kvec =3D { .iov_base =3D buffer, .iov_len =3D buflen };
> +	struct mm_struct *mm;
> +	struct iov_iter to;
> +	ssize_t res;
> +
> +	mm =3D get_task_mm(task);
> +	if (!mm)
> +		return 0;
> +
> +	iov_iter_kvec(&to, ITER_DEST, &kvec, 1, buflen);
> +	res =3D get_mm_cmdline(mm, &to, 0);
>  	mmput(mm);
> -out:
> -	return res;
> +
> +	return res > 0 ? res : 0;
>  }

[Severity: Low]
Does routing get_cmdline() through get_mm_cmdline() add avoidable overhead
for kernel-buffer callers?

Previously, get_cmdline() read up to buflen bytes directly into the caller's
buffer with one access_process_vm() call.  Now every call adds an extra
1-byte access_remote_vm() at arg_end - 1 and allocates a full PAGE_SIZE
bounce buffer even though ITER_KVEC buffers cannot fault.

When setproctitle() is detected, get_mm_proctitle() also reads a full
PAGE_SIZE from the remote mm regardless of count.  This hits
audit_log_proctitle() on every audited execve() even though it only requests
128 bytes, and doubles the PAGE_SIZE allocation in kstrdup_quotable_cmdline=
().

Could get_mm_cmdline() copy directly into ITER_KVEC destinations without a
bounce page and cap the get_mm_proctitle() read at pos + count?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/e9037120674765c4b54=
c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name?part=3D1
