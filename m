Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670391;
	b=RAWnqVFfzX43/vf/fdyVfCsuhsUjNv8QK6hm3f4IPNo/TlN3p3ykNF0L4G2K1N3VcqZi
	 +XUbxaD0kBMVoisSywyDxwMMzdkYtICkwTH3NNf+/6wfxEpq47j1SBrp9kseObEHcDkPe
	 4rFxx3NEWx039vJttcbi2pMeVJfXI0ojFFHt56nIJx1Z+OGrqSjHMp0Imv8FyQXJ6HGWH
	 bS+XFztTXk9jIuVkNKbqmgfLot1lEPAQTzO0tKsQtPhUlbRFewcYuhEQMOxz62HIKZ2Ps
	 9oI5m7GU3KQm/GdPOk+hBBzgzTcs1jFB/TxpsGpy21nyMw3/aASzY+yASrCq7p8auiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=0OsEWlUcUFOUrju+rV4yYjTq9jiskw21O5mL0QnkspI=;
	b=I3yVsRrYNCBJIRzUHCbB/MxMDoA4UdbLBIcp02PqtP4RDMG8YyjM/EHaI0Jyh2RH4E+y
	 RsbZ4myFQ96W6ZK7S05O1wNWXtrmVMgBRDDUcoCuNMlgB7DMOOhfS4k/W1YknPEqbsBLv
	 jKdzA/3fD5GHQvUsBWYvJpsmHSHMN+LKD3GKKtYevuhxM3cRkPUxxUC+Vpd0UBXaPc8U7
	 PleSkYm2WipOu3ZeDJYI+Tsp0+6RVc4pPZI2YNK2pH2UmXoCo0nsRt97IilSVN/DjiLPG
	 ueNld4W99EApstJbHNJiF0SM2wqI5NBf0mr8HH2j8RPq37S32y9rK6HwYCNO7sgjF9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="X+/2tStj";
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8D3606A31D
	for <audit@vger.kernel.org>; Mon,  7 Dec 2026 19:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A8D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=X+/2tStj
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b32daac9d7so1436607b3.0
        for <audit@vger.kernel.org>; Mon, 07 Dec 2026 11:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670390; x=1797275190; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0OsEWlUcUFOUrju+rV4yYjTq9jiskw21O5mL0QnkspI=;
        b=X+/2tStjOfeqwhlsdnDd6kDPCst//8roan59+8FC7F6uctiIYc8vy2ODTFtPXhiyIU
         wh5zQ3JF2vcvxoeEksmpYlmvUwj7/5pDEZHgW7FyOmdQmHTuC2MA5f3ccztjStt4XwId
         cHquk60f+iTSkN13El8QBr5lb38d/6rk0TEaA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670390; x=1797275190;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0OsEWlUcUFOUrju+rV4yYjTq9jiskw21O5mL0QnkspI=;
        b=jsNANjgTZM70rNhuGEiinnbk5iHGUDVKweQmcQ/gr+PMRFfnSBkjO87C1A5mTLhuhN
         /VUTjKCR+rPkDeynI1uMbt70wUced6Osz+gx5H3smp1IqR7KiP/E//gA11nPjNsLbklC
         0hAZxEEf2Gw5ZGblaSL+FMZ4XgmWQ/PL0cXqZxD8/QfgicSupTBbyUvtPLpo+SaoPPQC
         GtnJJWbOmEc+S/Qhf/F3JCC2LBdAOhXfB7T+buUmLt4G1kbnGUCIhkR+FeBfKzwxq7dH
         9MGY3is3qYZYzWeAFw8DVaZxcE3286291t4pr01IrAXYNXDcjb+Adc33RFtuXmZgeSbA
         YWVw==
X-Forwarded-Encrypted: i=1; AL+hErHE52PeekS0C4PpEaLVPKn4lKP4KPh3w/56FZiU0QMu0KcqGN+qDxfRMFy4gGWDwJOAT8mQsQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKjvwNUUYvrpQ9KQRCLSLeUNzX2FapXrEmxI9FfANZCLAgSNBF
	v7JjNl+FPXA8gqaHD1GmFKHLbSX+b4zgn0jDdnse63jCUAh8WRRTWILIl0WDoXwtz0k=
X-Gm-Gg: AZFdTZfe3JS3B1T6QDW9zC/TQDLooqJf+kXYNYg73lxvN0K5ce7JQftpJekym+ULmmH
	BK9jUp/uhKeX/ekKVKaCN6AvV+QUYbSbQqyCjOPTfeWuRHyU2BJjnT/A7jVXl3V6+7nBNQf4/sK
	JjOZnU2ljM5clZsR+RFOnQ40cZxP4pyJK63FsOVXl2Ro73/6Nct0ynrErl/Z3rqfPCsVDvTxZJs
	wcT3T22RWzImUkwKRz/dv2qJpQlOQdm8ozFF/gCEOBJoHjEV9TxRfHR4irnev/A+iiwpUtcW6bX
	cQmQehhOjB7T+1LS2OKAWbHSLFTE1I83oNZJq2U1qBKlR6B/8sp9R9RjSBur5BTI8G+6gTb5Pl+
	9Rsb1aC6yuxYip4h+8lVmtSQKFc2lUzxQn2nLomAEJAu/6DG6THYcC8AlRRTtNkw61tl1mxmMwl
	7/0dq/cSZ7odulWcxZOFAubswqbVOA6ab6rlRvQTe764eNd8/uMBEf8S1p/mbXYMxncGRO+xX/T
	9pdm21mSMpu1IrW5fJPwmxgmiffiIILe/1DizLOzDygis78Ga8AaY2tg48BiBR4RxJfcVb/96oF
	V4uMgXnbKw1qkL54KHYo8GGnzHD7rxAl8h+FrPaziC/RwdfvGx9KNft7ARNikCM+dZSs0PTSQ0F
	Ew2YEH26SwkeGRLpua36N38cUIBpCfSjZKUFHpMn/rqCHI0MSJprIY2Q4ODT4noTtny7H5H8lsF
	FdecmqjuLj9rQ2Nzagjl0qPu0nztY4weN5gU3ccgblWEBnnD7U58Ill5iS0zTBq/PsrHKMzgpHx
	pyZhZH0P7s4xJZs+32AFesXuqeKbiNJP+XiIdRRksez
X-Received: by 2002:a05:690c:c4e5:b0:8b4:e4b5:485 with SMTP id 00721157ae682-8b724f169d3mr2029747b3.32.1796670390374;
        Mon, 07 Dec 2026 11:06:30 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660868dacsm49872287b3.8.2026.12.07.11.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:06:29 -0800 (PST)
Date: Mon, 07 Dec 2026 11:06:28 -0800
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, Paul Moore <paul@paul-moore.com>,
	Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>, audit@vger.kernel.org,
	sashiko-bot@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 3/3] mm/util: make get_cmdline() and /proc/pid/cmdline
	share one reader
In-Reply-To: <9dfb81c6-530e-43b2-b42f-08106cb8c293@kernel.org>
References: <cover.1796349991.git.chris@chrisdown.name>
	<4e25716adf168f4c59dc0ef1d2caa889f1b4e1a2.1796349991.git.chris@chrisdown.name>
	<9dfb81c6-530e-43b2-b42f-08106cb8c293@kernel.org>
Message-ID: <axcDtICQv-P57oKY@chrisdown.name>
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

Thanks for picking up 1 and 2, much appreciated. That sounds good to me,
I'm happy for patch 3 to wait until it has had more review. Would you like
me to resend it as standalone then?

Thanks!

Chris
