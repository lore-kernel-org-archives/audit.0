Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143343;
	b=34Xr6EfihQLJtNi1d/mQ6qrqjKN90IwLrsl+ICoiAYM41k1JFv/rHQZBeiPS5+x94oO3
	 HidjRA6USKMBcepU7cjwPkN7oCrBSKVv/NU2z+0Gx70exbYX/u9quN37QInoJrYEpm7LN
	 cg5yXxVlzJLhcegB7yT4xG5Nrqt2ayfEPSgwmWh6Qs8R2zt3hvja2Q12RTeVwjOpTB8p5
	 VDleDmTVuplDpOgylV8Q3yxm6JLGbJjxymIGZsi5G+Q7O7MikzR6TImVTL2ZBiED2Dolp
	 uivAKJRY9IS1NsX+5LPufGVJZjHaq44rstGOsVV60Ia3SQ1gUxYGoax5OPV9UpILJ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ihutuxS3HfG1xy0k98QPs7z1RoW2gaMoweLuyEWZA9M=;
	b=cMPdkny4ZvL1BIFYtxGgF8YcfTSvRBqc1dhf9y0jlPeg/hirQA/Ax/pve1GIon03E8gt
	 LGTGxZAsjHBdGMPHW5yjSWswzL2Vjoe29Ym3n+zWPwyNDVlwSwE3/gFeJjxiRThGg0vI0
	 vFSPRVo8RWMJt9pdOqbIcsxcPdYDRXkFZ+Ll9eWp3CgiVDCEcbVln5zpwrMf5whbrpELU
	 tqdowB+gqQafXmb+IJZKciR8zLyMlY93mcrgX7E0vvH37Lh50woe2KXiJSjQ86a2Fsm/7
	 wnPswBzjD0/dn4ug4Ii1BsQCQA5YzO88vFoEUXXAYQ+cnnZ/oLFNvYTXdAkQfY9f6ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAncRbWI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A670606A327
	for <audit@vger.kernel.org>; Sun, 13 Dec 2026 06:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAncRbWI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61C01F00936
	for <audit@vger.kernel.org>; Sun, 13 Dec 2026 06:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797143342;
	bh=ihutuxS3HfG1xy0k98QPs7z1RoW2gaMoweLuyEWZA9M=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=cAncRbWIxKLoplkbYdgnrp7n/C9EN2NLsh/N4herDTvXvsGVDNgNIN3xMzPf4hDQW
	 WrIEl7P+5XZDSLWnDAs52LGDLKI3+2d2tbgoUVKjxXBNogUZFq0erN/V71velGlnCM
	 CVMpMDhbouQ7rsMzP4gY7bXTTvEbFyFgxK++aNap1ckn5mc5PmbeA4u5hgEa/t2aTe
	 GMGUIaJowKeub6uW7iRIZ6isc01Cd6FqqDWW6zZiUU8Ak37JsUbkXpY3+4PFWmjRf0
	 pjcj0fV+8+ZfQsyy+jSUNNGhImXHIlzbbAbjEyg4d1JuclXC+E2kM5D2Rrxhg8DJTS
	 VaJKF2Z42pYhQ==
Message-ID: <sashiko-outbox-266355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] audit: reuse exe mark in audit_dupe_rule()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: audit@vger.kernel.org
In-Reply-To: <20261213061633.2542449-1-maguicai@kylinos.cn>
References: <20261213061633.2542449-1-maguicai@kylinos.cn>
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
Date: Sun, 13 Dec 2026 06:29:02 +0000

> Commit 81905b5acbe7 ("audit: fix recursive locking deadlock in
> audit_dupe_exe()") passed the watch event's dir and child through
> struct audit_watch_ctx into audit_alloc_mark() to avoid calling
> kern_path_parent() during audit_update_watch().
>=20
> When a rule combines AUDIT_WATCH and AUDIT_EXE for different paths, such
> as -F path=3D/etc/shadow -F exe=3D/usr/bin/passwd, ctx->dir and ctx->child
> belong to the watched file rather than the executable.  When the watched
> file is created, deleted, or renamed, audit_dupe_rule() attaches the
> duplicated exe mark to the watch's parent directory and overwrites dev
> and ino with the watched file's values, or AUDIT_INO_UNSET on deletion.
> audit_exe_compare() then stops matching the executable and executable
> updates are no longer tracked.
>=20
> Since audit_dupe_rule() is only called under audit_filter_mutex by
> audit_update_watch() and update_lsm_rule() to replace an existing rule,
> carry old->exe over to the new rule on success just like watch and tree,
> and remove it only on duplication failure.  Drop audit_dupe_exe() and
> struct audit_watch_ctx, and serialize audit_mark->rule accesses under
> audit_filter_mutex so audit_autoremove_mark_rule() cannot race with
> rule replacement or removal.
>=20
> Fixes: 81905b5acbe7 ("audit: fix recursive locking deadlock in audit_dupe=
_exe()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guicai Ma <maguicai@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213061633.2542=
449-1-maguicai@kylinos.cn?part=3D1
