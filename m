Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666772;
	b=huDj40Oouj4ZIXDDwWQML3cNUa1LtoBptJoWPAWTr1y/DASDCBVvd5fBCZoHAOvsSz6h
	 mS8tPlIoZt4szBKuCnEA2iR2SaB2M25JIuFO1Znx6PkGoH0L2GnTNCKXb1yoZPP7fZ4py
	 A9uqGF8y2Z17GWzrWny+aDRALFV2os8Viq3pGKfT/AG6yW5QoPU1iVBKhm2it23DiAG89
	 2NgtE+lYdTIDACli9+r2fEsqRmEGFxlrK7keSFt3YL37ASvigDENdjexJ4zESdttWeFrT
	 RG23K8olg5hMrrOC3rC4Uaw7RQ7GDVWSZdXVIjdO5tSrqPxpFCY+k7mUBIpplM2tq4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666772;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=p09yniPevgh1cfCSR6T6e1eyl8jT9yQuCXwli0irtuU=;
	b=SUZRTIWbrcZmZKrZucHGvNA4CDUYdaP2+wIvezkrNnZ2JOXq8Kp+LwHbtdGh/QxfW9Cn
	 GGauzyscz2s6Wx7Iu9p+vrWZMzUDzQqPe8tdR3J94jZmojBn2LSqZ0mmhh3Q2Btg6/Otn
	 GHFXF4CdirqK510650BlUiqcATAUm1osxgnT/4zp9fRG+I3cF1tfEoXYr4VSSSsctSiHM
	 eTnmWWBTxdu8S7VBliNvDaR8BV7BpRs5Q1NuM1eRu573jV+z1Xkc97mWek08VoOij21YG
	 /T3lX27qE4s4v/M7z44rB9UXjhDA2V0ydMGXGc1mt52I5lUprDvNq0/HqQz6qfnmQ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aI7O0I5R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6BD606A31D;
	Mon,  7 Dec 2026 18:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aI7O0I5R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC5D31F00A04;
	Mon,  7 Dec 2026 18:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666771;
	bh=p09yniPevgh1cfCSR6T6e1eyl8jT9yQuCXwli0irtuU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=aI7O0I5R/Vu3H1gjWFCHr1/8bj3u/DVY1gJau/RMHcG3NXCEiqQfiR5rqFs/5QE+c
	 AnRJ/DFbK40iCnx1+eUQ4JkpfRewxaFN38YppC9tamD7+VcTlaL/xedKZgkXD/0gaa
	 BR70D3TuvixYmkQbgKWMnHfovK66FaiFsr4E4fDMOC8exozA4P0dobQr8VdBAS4M4C
	 uT1y90rBngT0ZVmEmbLVhDHGLMIPQgfORs/ecXxzTvGUkfFcJ1b9k/D3NBkAzX1zx+
	 fvB2LHwAjGoV4M7SvNt1MfAf/w0lTq+RjxB0w3QYr9bZDt0rpBfsC6HIct+9LpFpyG
	 y/L0nbS4wFt2A==
From: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Chris Down <chris@chrisdown.name>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
 Paul Moore <paul@paul-moore.com>, Kees Cook <kees@kernel.org>, 
 Willy Tarreau <w@1wt.eu>, audit@vger.kernel.org, sashiko-bot@kernel.org, 
 kernel-team@meta.com
In-Reply-To: <cover.1796349991.git.chris@chrisdown.name>
References: <cover.1796349991.git.chris@chrisdown.name>
Subject: Re: (subset) [PATCH v2 0/3] mm/util: use FOLL_ANON in
 get_cmdline() like /proc/pid/cmdline
Message-Id: <179666676755.4233.6979239765704391793.b4-ty@b4>
Date: Mon, 07 Dec 2026 19:06:07 +0100
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Thu, 03 Dec 2026 18:18:01 -0800, Chris Down wrote:
> get_cmdline() reads a task's arguments for audit's proctitle record,
> Yama's ptrace reports, loadpin and the msm and etnaviv GPU hang
> messages. Unlike /proc/pid/cmdline, which has only read anonymous
> memory since 7f7ccc2ccc2e ("proc: do not access cmdline nor environ
> from file-backed areas"), it still reads whatever the task has mapped
> at arg_start. That includes a file on a FUSE filesystem whose server
> can take as long as it likes to answer, and some of those readers are
> other tasks, or msm's hang recovery with gpu->lock held.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/3] mm/util: don't let get_cmdline() stall on file-backed arguments
      https://git.kernel.org/mm/core/c/5a9be3fc
[2/3] mm/util: drop FOLL_FORCE from get_cmdline()
      https://git.kernel.org/mm/core/c/6b0b00cd

-- 
Cheers,

David

