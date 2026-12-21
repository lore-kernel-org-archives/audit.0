Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882978;
	b=nWt1SSUB5Je1HCGZb0tJIeuLXWotuvkt4pvLPRD4vTX5/BgKWanGMkranBtxXnu+7zOL
	 f43Qp6/RnDHVxPw1WLPuzsFc72faOgmDywTVKgA/Jcn8emuduPG8AaI1oTTdu8ibvqCkO
	 i97NAIC/ea6ufLCMRySdn/n5hBDPTRhbnXIut2CHxQH2djidHHxxMawtg5ebJDEJFtErF
	 Sf3NRIX53ay+eBhk1rm4ppl0WVInLZFHCrWKZnAFP/xr5+kaE3xnE634PB2iN9UwpQWEs
	 ldUGe/fCF5CHjXem9YUKDVnPCgrXURf+4thIv/bWdOPZwctClTKFx8n++XlUkE56itA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=41yWsboOCuZOJ1XAy2lDRlbsg2yB9uLu2c5qgw+BCDI=;
	b=HOM0ppy9MudWNOAhSL6Fsl5XQLAQuipvYSHU/2ASdDvwDIHQn3o7Vxdo4pKoUurB5NsM
	 DPxtgvPUtw0Rr5/ogHLS6XDdJTpJhaBmGoBi0FPMKPjUmfSFtmOdtqKYotsg2YKhoPxhh
	 EEMPCgTDDKQUQd9AGMN0c64kJZTrGc7AogEtDdzRkvgwCxgy26P2Doz4mIGu+liqXZuz8
	 7fY/VSopcBJH0AdWGgUsOC4pG6Xfbc4atMCeWkIklBm6r4pTlWCRNWFVBktUYz3Ilthow
	 c3tOc2rTKd8MZtRRNyxFWcEVwesEgIcnKZTfWvVgGemCZAFYRRGMZDmfY0ipD+vAe9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Do0kYXCw;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041EA606A336
	for <audit@vger.kernel.org>; Mon, 21 Dec 2026 19:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 041EA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Do0kYXCw
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so1216415e9.3
        for <audit@vger.kernel.org>; Mon, 21 Dec 2026 11:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797882976; x=1798487776; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=41yWsboOCuZOJ1XAy2lDRlbsg2yB9uLu2c5qgw+BCDI=;
        b=Do0kYXCw25abgO4Tv60tN/YPQgsv5jgLcSwIbUsXDW1b+S4wRosCDWAPIaairbbjWa
         fLd9B4KjFUTRyAlLUPZOVcBvDrylC9rYu69KenCH5YOvAbZDc4Mha5OiW4t47EEt9kJw
         Tj0AuLrl+GMXDHLpmw1XU4aRT4vhQM0znhHR0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882976; x=1798487776;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=41yWsboOCuZOJ1XAy2lDRlbsg2yB9uLu2c5qgw+BCDI=;
        b=Ft7RvKYg5mrSRpO+o7uL1tx3tJdbAKyhLGQo3j2j8uql9KRTYG3lShuPJ57CNACps4
         u4yxrkij6j0AqHsqRYNpJynX2CJSQ18VOJHBEFTV9v4DVEzSFO/JqdO/8dgmEuUWoXwz
         SkXmjxwtRf2SVE3TQpLzEuk9vsoBK3woQ1kT7UnqtOg0BjsaQecwYURa8/CnhIv7jF5s
         JH9OtBKYdqaAcBiYq3Szs1bMfvaHNSXu1WL780rLw5K4omQHfI5KDitIMzHGOOvqbCil
         8BJuwRbWzU+s7x2vr8xZhOtkHyWg1GSa6Dz8SgXUx5RwG+BqcrCEcD+tpMBX0QiYiLdZ
         rqLw==
X-Forwarded-Encrypted: i=1; AL+hErExtgEFSMCoXGUd4l1YCnsjWg2eDVs6/wUUBOwHnTQL00UhpNxOldr8K8rZJJsdR6sjPsaGcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFCk9to5SV3EHw7hE/9YBZsDDLMh7aCzxclpUy/b8WCY3T+MTmU
	chkULpLoHaoRtDqhLmTypmzIGDfWy8mGBI4CyMjnDPY/Gh+I5o3+EXNfvTj9G/QKwNo=
X-Gm-Gg: AZFdTZelHBYGd3SnRyXe/FteW7ALYoJMUamUe41AmGPtvev8rVXGSQcU1uSD4s5zXms
	vvw124paLDyQqsFYoe2dNiV2Axf5tyzqBf3don6BhUIVGPuAYM//39b0F1cQwvicg+oi8tuNRgn
	UUNmUqBvfoNtoisNIRmGkUOHqUjVVxXr/bGexMniqjEbPcJc/JQN9KD5vlM362vgNEB4SRW4SGS
	mcFAMidVPcl0d4lF0hDyHIgBGY3vrAq0Ze9t3XbS11Md8f81NqpG9HIod43axkvOrauCoruDNUy
	mC6Au6FhCQUHDffFf44f1qmrRmGY1ZNMrmkhuG5eBeiZIpStaEhahegXg5xAdDTOvSi6pdY6Yll
	6hauSbTuzoCd7q08m09B+LYh5ubxOh9eXHmhOdB4SY1HT//S9NChl0YLrUZF1pWeyjEFKZyja7f
	wYuEFFdo6RCyCDFPs2iIwLZwVQsUpSPaHx5CFS6bcGEmaQCPbgk2MwdijWF/5bUWE1m22QKHwGz
	Sp31OP+WlAY0mAYRsh2d7egs61acb21TMOBScQn6IQUQZiJrO8aWyo9triRUT7oylJodtrUGMBi
	YCH2klI3sV5HVa0cCGJFR0gZVR1oxr7YcRszXIzea+E7zwQwbxDUdVKhBEBDlIvwGicwuAKKMa/
	AW3thJ0TXVj17s6NoZ774/jAvhQUxluOmJbeuRDDoKWleBMV89KE9+L86bBaFbJbcR5PX5O87eF
	gcNZzKnLohXg+VMX4bj7KWbkEAaISZCKoL+rsH/bf5g4Y2XiNZRA/g+npdYyYQ3EP1ZZd4CKwa2
	IgrE07y
X-Received: by 2002:a05:600c:a317:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdb73084e5mr91580525e9.5.1797882976253;
        Mon, 21 Dec 2026 11:56:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm177352625e9.7.2026.12.21.11.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:56:15 -0800 (PST)
Date: Mon, 21 Dec 2026 19:56:13 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, Paul Moore <paul@paul-moore.com>,
	audit@vger.kernel.org, Kees Cook <kees@kernel.org>,
	Chris Mason <mason@kernel.org>, Willy Tarreau <w@1wt.eu>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Subject: Re: [PATCH RESEND] mm: unify get_cmdline() and /proc/pid/cmdline
Message-ID: <aymEXRYTH6ON-ZuA@chrisdown.name>
References: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
 <sashiko-outbox-282070@kernel.org>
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
In-Reply-To: <sashiko-outbox-282070@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Does routing get_cmdline() through get_mm_cmdline() add avoidable overhead
>for kernel-buffer callers?

It does add a one byte read and a page allocation per call, but I don't
think it's worth a separate path for.

audit_log_proctitle() caches the title in the audit context until the
next exec, and kstrdup_quotable_cmdline() is only used for Yama and
LoadPin's log messages and GPU hang reports. Neither is a path where an
extra small read and allocation would show up.

The read at arg_end - 1 is also how /proc decides whether the task has set
a title, which is the behaviour get_cmdline() is meant to pick up here.
Copying straight into kvec destinations would bring back a second copy loop
to keep in sync with /proc, which kind of defeats the point of this entire
patchset ;-)
