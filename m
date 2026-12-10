Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904507;
	b=JhL1LG+qHBj2ah8YiRTNW++PRo7VSxA6/iPHRSET5mxcuJ6axWEqd3mkSzj0jHUfQjWk
	 hcYB0zjrROJMUP9elbfCmPG9aN4M5mvsENJuiNaSRAzytE2PbFtVyMaDYSd62HnnfmAa7
	 AVDX7BIEkHczGONYOHCW4LqoriKVsYKUQrkDLD2PuLHF+jM/mEXhlgMCa4GwI74cxsm+x
	 CqTuS1RIjN7v49W7f0hzpcaW7b0itw67uiFph2HPLlo4BPhiceaIHi4YZUv94agIFS7NO
	 +1Q8zllx6fdy4jZM7kwxYlMzdD1bRrNTlCTeXuOlIKMVU3JV6/MA6pvm/UbzPQQuJoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F34IBwzeQzwsz83O86MUTdyym5xcBFLEpP0ArR/EEYw=;
	b=btSJTgY5bSL7Gcps4ebsk8OOdfCUnPZvAKFPZE//dAQ1QPLlfIRm6Fjcf9FG8QCz+hzt
	 sShEp1cbYOyiOJf6wUfP3p00jRUHCIElcFBzmusERhMN36WCrY55tjrYEvnteKeUYuhmu
	 /pZ8YDchccfDq0MRDgfxjxTBesd6QwMtvo1cKnLKXm6GutP/doJ6uqWH2HSFx8CY7Ne6I
	 xzo4XR7U+/Zl+i18mlYB1S4arZVqS1KT2ouWOw/OKgUGaLVPutkaanfQS99nBl5X+zH6O
	 xzTGiQe0CdCFAaSWqIyTfZseEokxxt3VmwimURfoxgAweF37Zga279cFyOePViwDvYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="o0/1QXcj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3A3606A31A
	for <audit@vger.kernel.org>; Thu, 10 Dec 2026 12:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0/1QXcj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13901F0092B
	for <audit@vger.kernel.org>; Thu, 10 Dec 2026 12:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904507;
	bh=F34IBwzeQzwsz83O86MUTdyym5xcBFLEpP0ArR/EEYw=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=o0/1QXcj4h+3wmZaRMAhMyY4OjeTetsg2sontnZS+Z6P8jG+9ytCi9suUE5dhPAsc
	 5RBys6RHPncuhcLxrlyXgWjtYCUCGZ6Lwj18xT1mlZ/kEgMIwQzsMEDj5Hq4LPr7oz
	 ZfPOTnj96d74+bo8ggyBhB9PF02pd+g3PTljUPYcTyN5WbKqfYv2MNI93DDu3cR3e5
	 s+FXEOhI4WUgft6QPM3Ewpl5vJdQ9DT2Fe1ye4kEvMQHQGwTRZxX78/OzpNf9jXmTr
	 c7bTDzWpm5BHIAu96Cw4DOaGbh4qip9Li2+CartzGCZ74cUTV6EmPfBfpBTQ8H0zOF
	 YmRJZW0X2hqTQ==
Message-ID: <sashiko-outbox-260987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] audit: do not free the old rule's LSM fields from a
 partial copy
Reply-To: sashiko-reviews@lists.linux.dev
Cc: audit@vger.kernel.org
In-Reply-To: <20261210115139.174315-1-a0yami@mailbox.org>
References: <20261210115139.174315-1-a0yami@mailbox.org>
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
Date: Thu, 10 Dec 2026 12:08:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] audit: commit message contradicts codebase on -EEXIST and
  -ENOENT triggers
--

commit 83a3c0d037ab54ce886cea55ce4a1f487b411de7
Author: Qing Ming <a0yami@mailbox.org>

audit: do not free the old rule's LSM fields from a partial copy

This commit replaces the bulk memcpy() of audit rule fields in
audit_dupe_rule() with per-field copying and clears lsm_str and lsm_rule in
audit_dupe_lsm_field() before recreating them, so error cleanup does not fr=
ee
fields still owned by the old rule.

> re-creates them field by field in a deep-copy loop.  When a field in the
> middle of the loop fails to copy - audit_dupe_exe() returns -ENOENT after
> the exe path was unlinked, or fsnotify_add_inode_mark() fails with
> -EEXIST because the old mark is still attached at that point
> (update_lsm_rule() removes it only after audit_dupe_rule() returns) - the

[Severity: Low]
Is the commit message accurate about the -EEXIST and -ENOENT triggers?

audit_fsnotify_init() allocates audit_fsnotify_group with FSNOTIFY_GROUP_DU=
PS,
and fsnotify_add_mark_list() only returns -EEXIST when FSNOTIFY_GROUP_DUPS =
is
not set in mark->group->flags (ignoring allow_dups).  Because of that,
fsnotify_add_inode_mark() cannot fail with -EEXIST for audit_fsnotify_group.

For the -ENOENT case, commit 888a0396e154 ("audit: fix removal of dangling
executable rules") removed the d_really_is_negative() check from
audit_alloc_mark(), so unlinking only the executable leaves kern_path_paren=
t()
returning a negative dentry; -ENOENT now requires removing a parent directo=
ry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210115139.1743=
15-1-a0yami@mailbox.org?part=3D1
