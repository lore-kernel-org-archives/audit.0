Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795932378;
	b=3Bk438uyJ9d+ldGuGE78c/peSv3MISCUUXkwWxZobms5AIa+K7jInui8q7IMC/c0zTv9
	 0wprVmHTlozFQNjAW/t1DWg5UZGFHo7XbL+3/OGDeIUcBomJeE6XG/unYaAA6NRT3TuCK
	 JS00lNFJrK0I85HE/zFgMiZbiF/M93amvEvgSbGuf1s31a24gRPcKhXTu4B+UHMWGXZPP
	 7QUNWTdutsn01KYsE6mvfo8K/KyUg1Xh5QIr1DMCn+9AyPhJjsMq81CYkASem29JAc8aR
	 u3e/pBloqvSebT/0Y7S/si+49KBzy/LEoA2dBkqirYDEeqvyrE3S5dkWPKfMqIvtpvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bHG2Ltr54zE8QpAp2S/K05Z8CIyB7a25fK8N7Z5q8GA=;
	b=Eocy3rsQoH/PF3CX/oZ/zStB4UxEfwdTs6zgzSLyH09VkPEo+INUgUm+liW6FdBZXxK4
	 N9SGeyHCdRmNq5/fs92XrQtw1dMY656RnYqhAb55QnoUgb3Q6W4ovjJaReYj0NA94kt0+
	 cf8kOyZGUFO2BNa7bFLgw1kqbOtvVubeL2VnC5E1J3HvRXvriU/OV/Z5mEkDQK9Y2cGfW
	 e4aNLlXbkhwiLs2/Pc1NvK5Vym0T5lkUMg6NnlD0/QjWx+jwz/ZmnP2n7OgDRokpBTT9x
	 kUe7IX8aE6MWPbJLfkAXSCOjSxkMS6SldKgUkNH48+UUq2Jdr00ejTgPdQ0KICb8jkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6dvk9VZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5798606A31C
	for <audit@vger.kernel.org>; Sun, 29 Nov 2026 06:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6dvk9VZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20F561F00897
	for <audit@vger.kernel.org>; Sun, 29 Nov 2026 06:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795932378;
	bh=bHG2Ltr54zE8QpAp2S/K05Z8CIyB7a25fK8N7Z5q8GA=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=S6dvk9VZJ5od8qcRgo5k1dApyivG5Mroi4bOZP8SPmFtg7jYJho2xs8bl5qWXcMTt
	 GkabkKze/BK5xfno5ellmcj3MVlwneNzHbUc0OcBXFsnldA31Mi8MTmjTxVKuo1xqV
	 KPWuHl9rK0RfA/rqL1SxbeaCpCSjuxTDnMMf9x4NiViAR/S21GF+UbBABa5JDbBNIW
	 7XKCpihS/XwPzWbbO4Wg2m4VP9O/Kfejlx+Frxk3o3b8n7w2Q5sIV09AnWs2Jpjaka
	 WEQwppmqwibmw2el8zjJONOhSSRVX2Beq+KCmmBqVPwgdqIZTpxFgE33Y3QIzsQKE3
	 pivMh5v8HAMRA==
Message-ID: <sashiko-outbox-239341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] mm/util: use FOLL_ANON in get_cmdline() like
 /proc/pid/cmdline
Reply-To: sashiko-reviews@lists.linux.dev
Cc: audit@vger.kernel.org
In-Reply-To: <cover.1795891579.git.chris@chrisdown.name>
References: <cover.1795891579.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 06:06:17 +0000
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1795891579.gi=
t.chris@chrisdown.name
