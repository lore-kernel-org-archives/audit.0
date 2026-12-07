Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646173;
	b=Gdr94VjhO0jCpcYVT1MmBZ0FDDlutQhzCVoZ4U/xKYe2M+w7HS1KNArgi7NZavjbeD2c
	 6k3g7FkIwcrQJUvloPKz0KYlc7CzcKeGDCDdjuhiaX5YN3jzDucFNCpl+4fRP3kLYZqbj
	 /UpYste6kvRbtmyssNVLzYC8BjtMdPcZ0wC9K2pA2vQGyMAwiMvmwxo8EWe5HWmvm8Y8J
	 do5luwhxJKy8Jm8iSrRxBwgoXdtuxmK9aRow2FI25b4jKi/HpXzJVgn1gbeHw725zG8rI
	 P/Gj+KYDCyJbZPj9FUAtFuiFVluiRgsg76BcBEe781vO6H/9TSUpy6q+3ZGj4wM/ZSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qItkbmiU/FFe1JqDaml4rci8hPT+Td1mN2rerz28kX0=;
	b=DnuEn0N94PtjPSUlHH/SuS6G4QhTn/DyDpYujDJl2HUDoz19GoqKA8npbwyl6avK+6G6
	 z9H80WAkAxtkv6wF7E4g6cGllzqBQYH45tAwy6BiyPhjP1SWBOnTvc6Bwl/n14krd0U1W
	 quo3Ol00Psq+n+nM1zGzG6wdNsmjdXPL7jLaXV3COkoVhtTF5j3Z5KUFWsogyIx9BUPHh
	 qmw+xOW9Qu0IVMdiq90ZtkkKcW0Bi/O+dLpDYf5f7Hieph1pNQ24vn61JYNzjz2zFUGkj
	 OpZIRe0wI+RNGmtWHno3+JGo5eteY3ci7sWfBRNf/dFqGUahZxqrTgy4zpv9CRTesqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqrK4nei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E104E606A31F
	for <audit@vger.kernel.org>; Mon,  7 Dec 2026 12:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqrK4nei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF7D1F0093B
	for <audit@vger.kernel.org>; Mon,  7 Dec 2026 12:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646172;
	bh=qItkbmiU/FFe1JqDaml4rci8hPT+Td1mN2rerz28kX0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=JqrK4nei8a/t10hVkPrMjiGYcbIGlYuxKBqe7tqubDlTKFnCshW09gC4xYmCwiWS/
	 s0lrrYOYKaMt7dAHciEbR47Jqb5lomy2afLFQL7iJHQEUpWrcdt7FeLrF+su5Sa6Nj
	 cxHyfA+jmE7iqP0hzij61bjqXea8pnv97xxpa5KfBE8zu7o76HHJe/FIMUZ2gsv/kE
	 EHn7mjsZWiRJ/JCtMV2QCgNcVYejZXuFIzjF7bwB6GIOprqHDEj5ecjazr3uTjBpcC
	 Uhp6PX0/4DwNdANVqjpG9rP4LldHnbuH+zLIPH4ySRBxjwfiZRdee4qQ/LZ0CsR8Uc
	 vh+08TDotx13w==
Message-ID: <sashiko-outbox-254008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] audit: only reuse a child record that shares the
 parent's name
Reply-To: sashiko-reviews@lists.linux.dev
Cc: audit@vger.kernel.org
In-Reply-To: <20261207-audit-child-pairing-v1-1-c7eb4c5c1cd7@proton.me>
References: <20261207-audit-child-pairing-v1-1-c7eb4c5c1cd7@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:22:52 +0000
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] audit: redundant audit_compare_dname_path() call in
  __audit_inode_child()
--

commit 405b6ab185669d2d6b8066db7fe5a45e28134db4
Author: Jvc0n <jvc0n@proton.me>

audit: only reuse a child record that shares the parent's name

This commit restricts child record reuse in __audit_inode_child() so that
once a parent record is found, only a child entry sharing the parent's
name pointer can match.

> diff --git a/kernel/auditsc.c b/kernel/auditsc.c
> index 31c45f681b134..2377922020ea4 100644
> --- a/kernel/auditsc.c
> +++ b/kernel/auditsc.c
> @@ -2422,27 +2422,37 @@ void __audit_inode_child(struct inode *parent,
>  		     !audit_compare_dname_path(dname, n->name->name, n->name_len))) {
>  			n->type =3D AUDIT_TYPE_PARENT;
>  			found_parent =3D n;
> -			if (found_child)
> +			/* a child seen before the parent has to share its name */
> +			if (found_child && found_child->name =3D=3D n->name)
>  				break;
> +			found_child =3D NULL;
>  			continue;
>  		}
> =20
> -		/* is there a matching child entry? */
> +		/*
> +		 * is there a matching child entry?  Once the parent is known,
> +		 * only a record that shares its name can be the child: another
> +		 * name may be relative to another directory, even if it reads
> +		 * the same.
> +		 */
>  		if (!found_child &&
>  		    (n->type =3D=3D type || n->type =3D=3D AUDIT_TYPE_UNKNOWN) &&
> -		    (!strcmp(dname->name, n->name->name) ||
> +		    (found_parent ?
> +		     n->name =3D=3D found_parent->name &&
>  		     !audit_compare_dname_path(dname, n->name->name,
> -						found_parent ?
> -						found_parent->name_len :
> -						AUDIT_NAME_FULL))) {
> -			if (n->type =3D=3D AUDIT_TYPE_UNKNOWN)
> -				n->type =3D type;
> +					       found_parent->name_len) :
> +		     (!strcmp(dname->name, n->name->name) ||
> +		      !audit_compare_dname_path(dname, n->name->name,
> +						AUDIT_NAME_FULL)))) {

[Severity: Low]
Is the audit_compare_dname_path() call in the found_parent branch
redundant?

found_parent is only set after audit_compare_dname_path(dname,
n->name->name, n->name_len) succeeds, and none of those inputs change in
the loop.  Once n->name =3D=3D found_parent->name holds, the second call is
guaranteed to match.

The pre-parent check above already relies on pointer equality alone.
Simplifying the found_parent branch to n->name =3D=3D found_parent->name
avoids the extra strlen() and memcmp() on every child-record reuse.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-audit-chil=
d-pairing-v1-1-c7eb4c5c1cd7@proton.me?part=3D1
