Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956830;
	b=d0W+tBx8dH/vPTVGs6OkUbT1gEr5vP2j+pzldphqFPgLf9UeXibF+aPdK6yNLfTKbkJt
	 F+Y7bDT0KDfn9hAahO0n0/vI97qcZhOvvgwOaqjadEXQv9Rlj8mR9pEU7mAtLqgBHwtSJ
	 pvIlyM6W7Bu1gslFYbpMKRROD1Tib5PCHRpucFW27YuXmOBmUVDHGnBV938zRQTcX65Q7
	 DkIJR7HxkMYHhlZDpDgNsoMtaUp9c6+vTNGkgSaOqph3zb6eCKaJegVKP1rAk9CknFYaD
	 JqhNL7VRW+4KwbuLn+ECxyNC16J9BkTyU/OqkE3PQvBLujjNtk+IHbO8RACaV9/X7Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956830;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Mailer:
	 X-Originating-Client:X-MBO-RS-ID:X-MBO-RS-META;
	bh=CnKdsaNk/OuM0Fj5f51wSKZZ/YOFkmNThGwh5l+U1KI=;
	b=J5Nt9mF2LKeaUgPxD8W5fNEaxoh4BomIxdEvZrR8JwgzOoJ033I1VsEepUwRlMv2me+z
	 2x+7HaE5NWIyEeJAIMRB/nq0W1F3/gjmjrkc1n3nB0m4cBz2WOgtPw3FNrNRlOX6Sytwr
	 4Uc4+7zz77F7kot6OLAkdNNkk7zHe2PPbGbhHtk1WBG8e88JWM3XIPW/3g8bz5czox+tC
	 8+zl8iA4ls3FARdObXt913OYLaJgRnL+jzxkGi7eB4hhwEds04dFuZcKvP040CjwprcZT
	 7K18KGAS/ERViLV9i0jOZentQIL9W7L7bfsQpA6q1qNpIcIoLw+MZxvQL+TvMRLUvKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DZn5+coz;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFF9606A31D;
	Fri, 11 Dec 2026 02:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DZn5+coz
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jlv222qK1zMlwF;
	Fri, 11 Dec 2026 03:40:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796956826;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CnKdsaNk/OuM0Fj5f51wSKZZ/YOFkmNThGwh5l+U1KI=;
	b=DZn5+cozzrj1/8ICHuTUcmOEZ4RD6DliFQc544MpS9LXwOxS0xLViqESjIg04MJbzSkE1l
	oHKa9yHHu7fLb602stYNnmAuJje+Dea3ICn7WP0Oq3Fjxx4YQsflXEI5LY9SJIfANQza8z
	C7H1TsucN29IniC92nVJRzVXiFaFPHkAsL3GaKZ+7qR/XjBIkKA7XBfs/tIqYfYZscy2c9
	welemCFlmu4k3N27hT64UlabiAhUztiV10DpgDiu7waudT9UpAre3mD7b5/YVyQAYnnD7Z
	mBcoeMrLR+v8sfpLWuVgwwYHVz6LtZbeegM03j8AEBGlV+aO4lS3Gexw212NHA==
Date: Fri, 11 Dec 2026 10:40:25 +0800 (CST)
From: Ming Qing <a0yami@mailbox.org>
To: paul@paul-moore.com, eparis@redhat.com
Cc: viro@zeniv.linux.org.uk, audit@vger.kernel.org,
	linux-kernel@vger.kernel.org
Message-ID: <402780364.533833.1796956825823@app.mailbox.org>
In-Reply-To: <20261210115139.174315-1-a0yami@mailbox.org>
References: <20261210115139.174315-1-a0yami@mailbox.org>
Subject: Re: [PATCH] audit: do not free the old rule's LSM fields from a
 partial copy
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-MBO-RS-ID: 306c3c3335693c2d80f
X-MBO-RS-META: 61mukb6x1rs7qg65eerp7d4sfpahg6nq

This was found by AI-assisted source code inspection (Claude), during
a targeted audit of the audit rule duplication path.
