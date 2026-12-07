Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666750;
	b=Fx016mBoPrqmnCusiUL0RNa89Td6v5D8SBZwa3wySSoKsOt6OyEdLpw6/bLCQsnKzYDO
	 7RK9bIThvCn8oee0liU7MH18cnY+f4gsLcfMcF8ylDsb4iGqOd+krfYh1RPssDtCj8GYw
	 e9/l3wYrbUYfttsAEQpAag7I7KvS4nZztbfgVq6CUsHOJ2AEzCTxbLuiSdafP53BaF9T/
	 7wvfhV99p0EbAAwLbU/28x3RSXmMzzGHiXRpI5qXTe3/Lpt/1jy5vTprJJvGoiXtesMCN
	 Rd6BzNtMnBF6j8aTHE80ZnfbyfDGep3Jx9ywINBgYVAabfXCClEj7ivMWIE6aQBL1cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666750;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tWvMO56nNokxDOUYa7uav/AnFhp7RXCEYqQwE0B5NNc=;
	b=g44+8n8dVpbQtbjZ3Vc8vvAFBoz57WiQQT7vknyL4hWNr07MBiG+MwG2Gm248AW0pEAw
	 AkmQgG04L+Ic+pAM72LcPLeQV90BXPc69oZIdMprNUEbua3hWBnQBceyrnPAQOqOjzvUi
	 Mm5PTAosZYZ88MN4onu5Lkvzi0rNc46jwktpR2dH5iZduVJsN77LL2Pbdiuek7ARTrYll
	 x2qfb1jfBdr9ieNsiDUx9Q5v1nRm0KT6v6lWVuqMuh66JCdeyXhjES0hNlyx9rLdMwD5e
	 ojIkT8i5A+GemaRCTaHF2wpWD+YEIAryT6kWYYO6uPojxMatYWw714HB8Fis6tWoxvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7ZWUWbw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7038C606A31D;
	Mon,  7 Dec 2026 18:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7ZWUWbw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CD761F00A1C;
	Mon,  7 Dec 2026 18:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666750;
	bh=tWvMO56nNokxDOUYa7uav/AnFhp7RXCEYqQwE0B5NNc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Y7ZWUWbwEEfUFgPQCzCYtlB8/fYXKgsMPHWEs3Q/F64wjaKzq9DMN3fcbcwGGLvg2
	 xJQ6kru3Tyx/D/Sk2PgkmZi4lJkuCnoNKZdR9Tq0ONrnr2AvKPwc9mDeaGv+xMUa1q
	 k5nKnfw8YHunnxpJkU272w9nke/og3UpoHPaIhZb+MEAUd4s4qReunOdisSGTiXwNi
	 5CroFoCrV5f9+jXJlqrn0Jgclh03UQgC5yCtyITopzZ+XQnfD3MgaEhQTKa9vnH7dv
	 /eO6G+FHDoN8A5jdjuGAE1CmbI5nSdvK0n0xpOsTfykxhxDNtEdzkSElux0AWbBl94
	 1Xp/mXmisocpA==
Message-ID: <9dfb81c6-530e-43b2-b42f-08106cb8c293@kernel.org>
Date: Mon, 7 Dec 2026 19:05:43 +0100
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
Subject: Re: [PATCH v2 3/3] mm/util: make get_cmdline() and /proc/pid/cmdline
 share one reader
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Chris Mason <mason@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>,
 audit@vger.kernel.org, sashiko-bot@kernel.org, kernel-team@meta.com
References: <cover.1796349991.git.chris@chrisdown.name>
 <4e25716adf168f4c59dc0ef1d2caa889f1b4e1a2.1796349991.git.chris@chrisdown.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <4e25716adf168f4c59dc0ef1d2caa889f1b4e1a2.1796349991.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 03:18, Chris Down wrote:
> get_cmdline() and /proc/pid/cmdline each have their own code to read a
> task's command line. In terms of archaeology, commit 21a6457a79a0
> ("proc: Update get proc_pid_cmdline() to use mm.h helpers") made /proc
> call get_cmdline(), but get_cmdline() can only fill one buffer from the
> start of the arguments, so commit c2c0bb44620d ("proc: fix PAGE_SIZE
> limit of /proc/$PID/cmdline") gave /proc a reader of its own.
> 
> Unfortunately this has caused some divergences over the years. For
> example, /proc dropped FOLL_FORCE in 2016 and started passing FOLL_ANON
> in 2018, but get_cmdline() didn't catch up to that until now. The two
> have also come to disagree about tasks that overwrite their arguments,
> as setproctitle() does.
> 
> Let's move /proc's get_mm_cmdline() to mm/util.c and have it copy to an
> iov_iter instead of a user buffer.
> 
> Here is a (I hope complete?) list of get_cmdline() changes made to match
> it up with /proc:
> 
> - Before it would treat a task as having used setproctitle() when the
>   last byte it read wasn't NUL, and only if the arguments were shorter
>   than the buffer. Now it looks at the last byte of the arguments, as
>   /proc does, so audit, which asks for 128 bytes, cuts a title in longer
>   arguments at NUL instead of logging the old bytes behind it. A
>   read that stops early at a file mapping is also no longer taken for a
>   title.
> - Before it would append the environment to a title wherever the
>   environment was. Now it only reads on if the environment starts where
>   the arguments end.
> - Before it would leave the NUL out of the length it returned for a
>   title. Now it counts the NUL, as it always has for ordinary arguments.
>   Both of its callers trim trailing NULs.

There are a bunch of other changes here, and before applying I'd want more review.

I'll apply 1+2 for now.

-- 
Cheers,

David
