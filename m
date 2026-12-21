Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877023;
	b=gJYx5k9IPDLEzCYKTYnbtdgvfzqqq+lpHQmULp2w6+naoWRtQv+MtSZq8tWAgNJmTNiJ
	 1bMyMUr1thidLIzauzXkVmhEEhwnG7FKFpVxJPEGYjldDNgMLPVsOdW/bR6JHO9AE9ETq
	 1sRwd0FP5yOAINxIEK4+C3kG4ClTjU41vreAj7DOxypOQ9tmLZhimfJDTShK+W6VhnkDD
	 Se8e5gN2234v0J59f5I+kwNnI4WdNn5YYU8noEif0Z/d8mYmDvipEscaGkv1NI4u25LSh
	 MEcp7kEbulLc0aKc+mGT7U4z38Cn4rgMNI2kiyFOUaltDk7KlhzH9m9kbw+2GvML8ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lWqdo93z+u8+HEEU06DXgZAda+xEiid12SpsZHnb/Yk=;
	b=OR9oSzuqBBoIlnbriT2rOHsPLuIDpRhZLXCTMF7OYoCy6k3MuFC96RaYrBTLiipVnw0s
	 jY95YCr2P/yKjvJX1dHa967rwbWwMnTt6aHvRZEUTEBSQZebfBpja1S/bfWKb1x5LfR4R
	 vjtfBJW5Xn4o2u6aAJNT7M9KkEvxmP2oqk+S/oujWxMxiqugo7FIqNHOHKlT9F0uYg2q8
	 1h5FZA415zBkQqeACvFb9pu9VDhPfH1GxFxuoA10WxmGmT4qMhL2KQU5DaJ0MiPUAaivx
	 E7wDhLu1JelEzlfvIxXH0p6isaqeUjuvunnDY2/ayitLflWJ9w+x60uEwOe7EUNViiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFGlFmeW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18548606EB2C
	for <audit@vger.kernel.org>; Mon, 21 Dec 2026 18:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFGlFmeW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01D51F000D9
	for <audit@vger.kernel.org>; Mon, 21 Dec 2026 18:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877023;
	bh=lWqdo93z+u8+HEEU06DXgZAda+xEiid12SpsZHnb/Yk=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=bFGlFmeWgyR2/Mklzj9v568WWHcMiRbyx4CzvVDa8jHTHGHpW9wg1lII2+z5G0d05
	 dGpdQVSBISYRfN1YHXM/fD3+gnMKDmAbp/NYGqH/sR36eNjgLJbTn0DQ/a8Z0cB61n
	 g/wpAYCfe8G5lv/ndABSlFoNkwyP0ZFNf5wfDU/UEN5546zgUqadS3QzeY7tNZZc2r
	 ZxHbNZUSHrHw16H+Ye8ZaEj07iH6gmLhUvkkeTfd3zwhgLGLsRTOJhVirOeK7CpG65
	 vzwmwCuaoE8oujpcEF1Ir5FliOpaB1eq2NYrQnl9l+f/n7dbz1afm517jzcK3N2sUe
	 7zVstRGj8nl8A==
Message-ID: <sashiko-outbox-282356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] audit: free proctitle in context so it
 can be re-set by fork on exec_binprm
Reply-To: sashiko-reviews@lists.linux.dev
Cc: audit@vger.kernel.org
In-Reply-To: <20261221171316.1184659-372-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-372-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:17:02 +0000

> From: Richard Guy Briggs <rgb@redhat.com>
>=20
> [ Upstream commit b09cfc161840ad3544812ad17537b4dc0e40506e ]
>=20
> Between the actual process startup (fork systemd) and the executable file
> replacement (exec), systemd sets a temporary file name (executable file
> name in parentheses). If an auditable system call occurs at this point,
> the audit context will latch the temporary process name into the cache.
> This name will not change again. The patch clears proctitle into the
> audit cache when the exec call is made, allowing the new process name to
> be latched.
>=20
> Suggested-by: Roman Dolgikh <rmd4work@mail.ru>
> Link: https://github.com/linux-audit/audit-kernel/issues/170
> Signed-off-by: Richard Guy Briggs <rgb@redhat.com>
> Reviewed-by: Ricardo Robaina <rrobaina@redhat.com>
> Reviewed-by: Bradley Morgan <include@grrlz.net>
> Signed-off-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-372-sashal@kernel.org?part=3D1
