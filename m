Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945450;
	b=wWZ+9GQY6OyH/k3IWYghAlkjWKxH7/+IaWOIdslxsdfwsS8ejjOPCPTfLjIVHfl9SlD1
	 v6E+HSf1NqpxHIM2TMucg8QzH1JXuge0yG3XQ3SGPv/sfQlZUNvAxftRgpXAWmjGtPoVK
	 tQy1FTyuVWf74aSZpn3nKkj0oJ+ObdcPHBeRY9LX9XpWwAbrCYG6IcUVGF97D6tHB7jBq
	 mvyb1IM7+YbnxS9olXtjuoxT8i4XhGtx8GxM567iyuCPS1YgiRhCEU/p26FOd7jb0ne5V
	 xBnIHB/kTmQYND50A/swEKH5tJRyXm9+s35ln2D+eUoi4eSJ8Z6zcEOE4hOLg3hXX2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945450;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/gJ3/KYwQIccGCEkwqOOp4/qL3uKYGb4xChcwrqC74A=;
	b=N5TZEUOD79eYMa9Htcqh/0DAJ9UFRc4/T1AS0uy8aaWFJCxxkdS70SWLIcwLWnXuU4ed
	 g6eCPIFcALiN06ZSJ7rXqMAc2/d9ntkcjje6iyFsOh6t2lM8s1XbnMVRuyU6sXf2U8Ec2
	 jzaPRmyeMPHGA3uIzoBaGsD0MlsOXjzf0Z0SUw9KQSUgt3w2XgZ3aJDWQpDTqXUTZm1Of
	 SGR00QWPnSvL2v7321p1cRPfWAE9aM6fRU1/uGM3vSQqUV6wUt2WmG53h5sF5WFOfCIuz
	 7qRlG353N4AoZ4nh6uuI4WXTMlbgTwnUQy5kOUMewKhN2rgjP8f0nib1uPf3jziIJrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cO+7FeHp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E06606A32A;
	Sun, 29 Nov 2026 09:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cO+7FeHp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82D211F000C1;
	Sun, 29 Nov 2026 09:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795945449;
	bh=/gJ3/KYwQIccGCEkwqOOp4/qL3uKYGb4xChcwrqC74A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cO+7FeHpVC+K1/qOYHjMGJJnQ9OHTS6ov46oy7TTpzJHeb36emTIV3HG283ePqBTK
	 J6fBswN4h7uBvFX2olTQll1Nd0EJFD0+3PMb0Dfee78Ec37yGVknvk9fg4juJzMlpG
	 By4i6t/7A+iXjkA0RE3Q9hwScFdGPVpvQoMKgpP4xxX8Lb76yFObmVlw6tjh2tdhrN
	 m4CiqGkyekpWXzT6EgFPs4GagJKX0zRLT8w45Rb8Zxz7IOM6oqfU2mboHly04mVgkz
	 q5dMOrnR2jdvZadB6b4F9kDgdreDIrmxFQDq/+PSEURSPn9d6A/a1d1t7et654n6Hh
	 VuqrOukyELe1A==
Message-ID: <cd105eca-aec9-4310-8479-4e33cee1f6de@kernel.org>
Date: Sun, 29 Nov 2026 10:44:00 +0100
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/util: drop FOLL_FORCE from get_cmdline()
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Chris Mason <mason@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>, audit@vger.kernel.org
References: <cover.1795891579.git.chris@chrisdown.name>
 <ee6684aab8419d0d4c7484673194b61c05bfd388.1795891579.git.chris@chrisdown.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ee6684aab8419d0d4c7484673194b61c05bfd388.1795891579.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 06:51, Chris Down wrote:
> get_cmdline() passes FOLL_FORCE, so it reads a task's arguments even
> after the task has made them unreadable with mprotect(PROT_NONE).
> 
> It has done that from the start, because access_process_vm() used to
> imply force, and commit f307ab6dcea0 ("mm: replace access_process_vm()
> write parameter with gup_flags") only made that explicit. Right after
> that, commit 272ddc8b3735 ("proc: don't use FOLL_FORCE for reading
> cmdline and environment") dropped it again for /proc/pid/cmdline and
> /proc/pid/environ, but get_cmdline() was missed.
> 
> None of the callers of get_cmdline() are debuggers, and there is no
> reason for audit or Yama to see arguments that the task itself can't
> read. Let's drop FOLL_FORCE, which leaves get_cmdline() with the same
> flags as /proc/pid/cmdline.

That will now match what we do in get_mm_cmdline(), and I think not using
FOLL_FORCE would be great. Thanks!

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>


I do wonder if there would be a way to have both functions share a common core
helper. Not completely trivial I guess.


-- 
Cheers,

David
