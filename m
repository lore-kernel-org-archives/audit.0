Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350694;
	b=GcuTewd53DR3Li9tdUS4b8fsdBebrkeBT3g8GcG659pif28t1euDK+QqFhApB+xjaVlO
	 wrbid6Ie02k5lsAQl1vkzQ/t8v9tb8xjlKh5aiVJbeB8ZvKvz8cjlUJo/UjGGie7tv1VO
	 vL2dlve/kLrpGTYcG1++mVoqBP/vIk+PwC5l/ZYXP4KHRkzW1Q+BiiCFl5KAp3jZfEaOj
	 OIIserApq0u+6K7jLs8cWliSlggs7rY9wfWmVu6ujGSZSmxY3CJoZL5FJN9TiLZV8Q34Z
	 5LF7W/64waXwAr+0GzAVBhI+VdGIzlLTXULuV2SD0Plpu89vGut8LezgpBXGLBaypRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=9dg/DgqgGFu+Yc2CuhRCEIshNQR2Eon+OOAcafhUH+U=;
	b=uYqllgFgoubPWJ78e/QqpXC+dQcrqEfpjFbtWIaQdz7DzWUSKqy2iwFfiw7uLxJ/SbA+
	 aZ2UlXAXpDbfWjrE6fAOpe2F6koZekaawkDF+vIQ1Lv9APj7oZScIGfjPSDH97R2pX/ka
	 eAq3JPnosLsQn62D3sB666znb12qvo2doOUXCTGCv/eBF3LgXURwkbpZmtuiZ3umrgQry
	 Y37gzqr8YcT0EyIRBWHOvaKwU41t70+V2kYiyvHS2ctEy0eq5A/bHP0cHiEq928lSYVp/
	 DUKW+JyW7NqzVAePiLGA/B5WvSR6fDB88+1pPgLGQ1hrS1pJVOaxWSqOWOio/d56jZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="dE/i6S1q";
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E366606A336
	for <audit@vger.kernel.org>; Fri,  4 Dec 2026 02:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E366606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dE/i6S1q
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67c58f18765so308590d50.1
        for <audit@vger.kernel.org>; Thu, 03 Dec 2026 18:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796350693; x=1796955493; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9dg/DgqgGFu+Yc2CuhRCEIshNQR2Eon+OOAcafhUH+U=;
        b=dE/i6S1qgO+n4+iRjKk41hMBmuwnO5vJRgEgSxbx1WyhLNk48KnLLuOCcqaFMInepD
         ax+ClzLsrK7obVC8irrXzCQ+A4/TDf/DVbjVsy/hickA6kxDBBM7w8MEK4htc2hW/YdR
         SLDuxlFmLb/8oUjGx/GoBCC3kANhsa5huTGEo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350693; x=1796955493;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9dg/DgqgGFu+Yc2CuhRCEIshNQR2Eon+OOAcafhUH+U=;
        b=VKeXdv5GKoyh0nBdBmy/LXXY4pLbxl2nv1/sJwq92a/4DySVuDB7i0/Bzy/Wmwtnp1
         mxvMaXffHGB03/16mKdpLa7ZBAV/kj0pbhqffzoVTfNnU4IDb9VQaUbwFPr5D0CsoWkI
         ThFdGp/D8XgI/EEAIlQUWI/Tj5vEuJv/EfPXq6HAPLBRBAOXt8ea64umCVWRa/EgzIUG
         Ys2tTxDHJyTnUe9JdUODDug7cS/MS6U4kHrKMZyG30kWCGcH2qwblAZrXIQOIKVpDYcU
         ey2vfJo7wDpy0A5uwOFVs2rcoI6Lg/SO6lOd+xkW6HhQeULKFiWe1OVHO598o9XQUe7u
         3QOQ==
X-Forwarded-Encrypted: i=1; AL+hErES5lRcG3ZLCMmQsMVwovTgW1A1TNkms2f/okVvh0xSOVy9i0yvnAMhq0kxtRJUM/TOrY/mUA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/fRpnQtar6LpcGrrEXcT7ArgzuZAe6gBEJC+2cWMGH30mZh57y
	z08qTWa86bxCOxnHdF6PoSezuL1dO5KyEXH0kx7hxkOtckc9s1/hxs2nX0HCe3d34uY=
X-Gm-Gg: AZFdTZeVCu/bKr1oAX0KmPfC4gbZ4Ouwy+nWS4nciovOPcP9kkBxO+ElLk/LhxVDWYf
	NZjNNhBKz+0p4RWQ9atzT+s3o2KBEXbNWja42aP17cOpESbeHt4j6YBWOudsyC9W/Fgqip9NVQu
	GGP8SP/V9y4aXxSWtgkZV1UmVKWJNApAy/OKTjZAbirAphb+kbH5v01ttTmnjDXOUOvXgHL6mkO
	EZpOQEBjh03HwxxSOVezHd/JaE5fyh6BVlPtPQLdCQgKvoWAV6JyM/pqRwbU/sAv9DqK3GklzWw
	4ReL58SyDfyUlU2tsSLj/VY7ic5OSVt+hcfZ12PuAhnMwJrfMSUAy/PlOS1s7M5jtc6PtEUaijd
	PAhaJvYv05jUutzWgYWL/KSSJUpMZt/mRyv4H2V25vNwmYdZLibQKGOtM+NM+SOiNJy8H95x1pd
	fxvD4Nq4xvOJTeLOgUa5m7Gjw8dPqQ52fW+OPcJbcT7K2YbIZNxbzKBg8S7auWvADv6G2RAB/vz
	TDa6eD5AviBxC3qDdZipBcMUVJC2PO9kbZcssgXZBEgqGLzt/MDGuyl4apY38yWMNv7xr8NkHWy
	JKeac5x7tVTaT/7QDoGzllYPAdkp8c3ch1Mj6ErLM8TD4JR3VLUUNTuoinbV0+ZM5p9kRhqWJ/I
	Scbgm91NL4hGClhy2/6Fsw1S0uiCKKMdTGLo+DRKyU5T/PiC95s5YW6rweMdrSY9qsS/guHjEPO
	9mAPQTeTPWgm6p4E/NG2c1NsErseNqxexnXHx5LxiZ1UC/q4XT05pd50s5Y1eM5gcQOlRvaYAGv
	wEA2lIH1rpOBr1py4T5bGfI1xa//bcq+MQstk0gSNPR
X-Received: by 2002:a05:690e:bcf:b0:67c:70cf:c90e with SMTP id 956f58d0204a3-67f6ec8d9a6mr272143d50.39.1796350693224;
        Thu, 03 Dec 2026 18:18:13 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c087d4bsm459656d50.4.2026.12.03.18.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:18:12 -0800 (PST)
Date: Thu, 03 Dec 2026 18:18:09 -0800
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, Paul Moore <paul@paul-moore.com>,
	Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>, audit@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/util: don't let get_cmdline() stall on file-backed
	arguments
In-Reply-To: <c182f78c-49b7-4526-a3ef-fd56c1b12c0e@kernel.org>
References: <cover.1795891579.git.chris@chrisdown.name>
	<3b7ddf9df487575f1fafa7c35d8653ba0181329e.1795891579.git.chris@chrisdown.name>
	<c182f78c-49b7-4526-a3ef-fd56c1b12c0e@kernel.org>
Message-ID: <axIi4bmIfw6VkxNa@chrisdown.name>
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi David,

David Hildenbrand (Arm) writes:
>Guess which commit description I prefer ;)

Well, now I'm not actually sure! :-)

Either way, please feel free to take either patch for the first commit.

Thanks!

Chris
