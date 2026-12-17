Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521905;
	b=MbRoAJSgK7GbJaHR62uiObXLwOzrssxq/Gekcnnb7XeP88sMCc6hpPJXxXBTgh3Dcsin
	 2x2YtnkRmXSV7PeaHsW5TQMD0u58qMZPRWr/c5EYvEtrmJRZXaDBxdlu+EjODZFdx6QXf
	 Fx/1840dHOyNXsiq6N5+Sf4d488lMa1UPwlkPbZU/iPoyZP2vU5RzCcMBbAKWopxanKeM
	 E2JmAKsebbLdLsWkQ8U3P9+JBAeP3WKBDxhpnBhwGBNLPm4LT+buXAbsJy3LSBPSB0iGp
	 jO7h9T30zKkjp0/4qf9khwdW8aqxlT7MNQX1MuQJohYJXxgQdHFWlcn9VXpl8tlkNDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l29mpRjpMva8hxjIr0zajfiisugDTyeXUOAmDmU9Luo=;
	b=Bt4CgPywmcPLXemyse1vOO2BiE3qZeKEZQOLH4CFzJqlzTgdtiVc/MIz5LIsBLOotHhE
	 U8US6iXBn1EBlky4pzjdhwk0HN60lvcxkSVyuPr7VKXfk3K0DAT7Tm4499mG/DhpeX7Iv
	 Y5FAjraEijPDCfW9oCV3sDF8+mPJrIOND25xDG0Wx6zUCOVY6nMm3wOnd4sAND8TrD4is
	 L7yNPTmVS7sRSM0if4II2o5JxQ/bpsZreTUTtTO1ZLRwhbRa4bis9syp4/LnxcVG5YKhi
	 ctAShD4nad+bzqCX9F1QYf9/jWTu93TIv4yvk1TpOS0x8+5X5IPlGljVy205lr8OCIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbqzavTp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8BE606A31D
	for <audit@vger.kernel.org>; Thu, 17 Dec 2026 15:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbqzavTp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5892B1F000D9
	for <audit@vger.kernel.org>; Thu, 17 Dec 2026 15:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521905;
	bh=l29mpRjpMva8hxjIr0zajfiisugDTyeXUOAmDmU9Luo=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=VbqzavTp49PeEyoGxLFeZGEzxh+A/d3rLumG+ruj/iSdOwCChPyPAv/bUUYrNNnAV
	 Xkbf4x9s5i6cnBzktOtUpV7EFM8legl220m7PlGNoouvfJTs6P+8mhfCpoCKXmSJw9
	 t+k+ph0RmyqXFvw7lKrFveanMrBr4Y50RXY7OkZVixbW0SgTTdtXuBpqI1PG7PCtxe
	 oFexgc3Qba5XgvO/PVXaldiun3JGvRyTlFeJgW6jNoEkgALoZk4VkJmpo3vnT2Q2eu
	 ehAwEKM0keBoMqSMmqyryUET+stEO/PPaYMxJWan7KhODR2/vKxufXs3Nws9m9lk9H
	 JxC8nN7UAhFzA==
Message-ID: <sashiko-outbox-275581@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] audit: translate the ids in IPC_SET_PERM records
Reply-To: sashiko-reviews@lists.linux.dev
Cc: audit@vger.kernel.org
In-Reply-To: <20261216-b4-audit-ipc-set-v2-1-e104eb0eb032@bacik.io>
References: <20261216-b4-audit-ipc-set-v2-1-e104eb0eb032@bacik.io>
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
Date: Thu, 17 Dec 2026 15:38:24 +0000

> The ids in audit records are those of the initial user namespace.  But
> IPC_SET_PERM has the new owner of an IPC object just as the task passed it
> to msgctl(), semctl() or shmctl().  If the task is in a user namespace,
> that's the wrong user.  For example, it logs ouid=3D5 if the owner is 100=
005
> on the host.
>=20
> Translate these ids like the others, but only when the record is written.
> Somebody else can write the uid_map during the call.  If audit translated
> them before ipc_update_perm() does, it could log 4294967295 even though t=
he
> call succeeds.  Afterwards, if the call succeeded, it always gets the same
> ids, because a map can only be written once.
>=20
> An id that isn't mapped is logged as 4294967295 now, but then the call
> fails anyway.
>=20
> Fixes: cca080d9b622 ("userns: Convert audit to work with user namespaces =
enabled")
> Signed-off-by: Josef Bacik <josef@bacik.io>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-audit-i=
pc-set-v2-1-e104eb0eb032@bacik.io?part=3D1
