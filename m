Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351752;
	b=h6mgWAoOX/wnm8gVkVfFEF6nyD18NWmyD1gaAwdkxkH4ciHd2NlJ6h2g6uTTNVeM7H1b
	 8MGdMR5UmQ/whxAEGN/MtifeRnfPgBlLTDhO5YJBteaKzYODFqvLNMlpxS9BTfxFWFa3A
	 8pKGHqsoPp9zD1PpMDyt4Yiy+NrSRRI3bOSB4GM4XOSzdMn6vkas6gCOVCKrL9fFrTO3G
	 Py51obuVLvwOkMRSny34AoPuHR19iRs7Tm+a4sPq06Kt9+pZ3z/QLQ3E9q2vJgyvTXY5X
	 59oZtny4/NuI4jV/HFyjoRKr+q+zpk78+oDD0hajTxUD9lsrFi2VDAeUMgfe4teLxMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fTykxtAKqCgLOqG4KhtcJEmpEnypnvIu7r/s/HC6Wv0=;
	b=Wbu4wS/n/hFcm/oq8emLAKp2o4dxOe19ZjDzXqsF9CrKqXrqH+kt3EdoNY4TVBb1fbYI
	 4kDitToUKPS3U2SNyWt8mwVROILxe6Tpd92zUUHht7pkIxWNAx+y0j03djJZ5S6+QlDfj
	 WJVBiBmWzzTdJcxPUP+EnDMMjIsOsG5ENONnxAfFxfl4ddYGDWX2c/SfZdNyvThooab9K
	 2xb0TeD2ow5VVvcIrh+w45nY/P+wzbz7jRKka0LzdmQQaeEYlU2dQhThGcKH7VmPHjk90
	 zc3wm6zReeFS89r21Y6ouMQLEfwyxsU5J8+rhbwZBsl7P5SCCh7GYm27r6bCORgfjqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oy5oqi8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3166606A322
	for <audit@vger.kernel.org>; Fri,  4 Dec 2026 02:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oy5oqi8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF0A1F00897
	for <audit@vger.kernel.org>; Fri,  4 Dec 2026 02:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351752;
	bh=fTykxtAKqCgLOqG4KhtcJEmpEnypnvIu7r/s/HC6Wv0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=oy5oqi8Ah0SD3yVaziCvtOVzY14k9C1XdAKdOV0+yRPznrYmiGFYc7lNbgOtr7K7i
	 H0ctpYmxkMv4LKWVmkU7DhJDGv4lIz8kE6o8E+n0CqiK6mwGPxFUoscrF2g7esfmLD
	 Vw0Fpk7QP38gJb68gUtHotx9S3t3NQOgLhd24JC779Figqgm+wTn53hYXi0dHX73vs
	 FzgUauMO1Eiq9P6Za8Kt27jOglXMkhgQ7Iqr3hQIa8HuU9YlYFAPtxlNasBZwDmUG1
	 eX3WcDjobtjWWPm3DGzyPAphBrcSLN8WURVQE9ppgbPTtsG9x62gsIQJw0x3R9v9wy
	 FQ0mDeuQR4pNA==
Message-ID: <sashiko-outbox-248985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] mm/util: use FOLL_ANON in get_cmdline() like
 /proc/pid/cmdline
Reply-To: sashiko-reviews@lists.linux.dev
Cc: audit@vger.kernel.org
In-Reply-To: <cover.1796349991.git.chris@chrisdown.name>
References: <cover.1796349991.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:35:50 +0000
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796349991.gi=
t.chris@chrisdown.name
