Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867763;
	b=NTF7eSeSClg8rlljefPMvGLa0BVg7nHy7dvl6w5NK6FLkpDgiSNUaRJE2veIGlD8ZDyN
	 1DmhiHhL5U3SSuphZXRS2wHXzgUwYjV9EQD5T3we26nIM1uGmbtfE5+ViKeGgUpcr7hnT
	 m6kJobgEY1oAQO3oxWmByBSAdaWknb+wf6YU79MpvdnzaQjsICXgcscWH8i/PdiCUK17r
	 YJx/1/UvBlXO0Wk2HXF6HZ25KrV65r/H2zEFhEaChyXmXxBu85uH+6+dv3PSQGPsn81EH
	 BEBysMPNE7Ev/48Ca8+AWuJttSFDDG22r6KltBkUoZwtqDdGWd3KYhrPuWl5hN3lT5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867763;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jj1BpH/zYxqIL2IL3K7kainRYi1dboeGs9WeNNRGMRQ=;
	b=HECQjlhmbGT8uRemkgJQ+fV2fqLLq/e3ur6YacG16wG1aMgXSdnL1CBsauWza6jAegNS
	 xc6ZkSIMIh739xKa2k3DjIYBs3FilWyhKInWWblCbwJzFxY6/gunrFmPdEcLreOIB/CZw
	 oa+ewAcwlnjh5lYDroJfx+8wgDHsvb3SKnDiGqMl1Nof2r4vK0D1mqujkdwp+12jJCyM0
	 RRUeDS7SakuzRm5m1QzrWKwGRzj2jkgeD9QLfas4prXKdbYhnqbohbwUK3zhvP9lcJq9I
	 87hFDsZ+aiksi3Ho3jT+aI09HcretVIE3d1DqAsjn8nUOc4LCsYWAc3EZ6+uRArU3IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NrgkF/CX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A88606A31A;
	Mon, 21 Dec 2026 15:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrgkF/CX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 114C61F000D9;
	Mon, 21 Dec 2026 15:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867762;
	bh=jj1BpH/zYxqIL2IL3K7kainRYi1dboeGs9WeNNRGMRQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NrgkF/CXGAGCBaqQzmDDlyuvi/EFv+e68XqGbnATbftKgycdF1+OtoCybWgl78rRr
	 olClc6JfY4d/Lkb3gXu8oyWsmfK2mlIYxZwwZYbU187mbeNc9l0BApKw6Jv9gRTqyv
	 XsjIC3HK00+7AGVD7UekAoTCguV5fvqBetX7VgMcYLHCTZshHX/T+GCoeJJKAWvTw0
	 9GC2BRJeXJAtGjBOe64Pu0LCqwsjOrcbECxvbHv4HKwJ0GHyYmIsLJ5yhtFmtbHUcQ
	 ma7vJK6hK/k+hmo7N5DVduePZc0pmzfD9+eeG0LmjtqqQZA1TEWhitYVuRz/NgIN2J
	 plEFo55vPTUdw==
Date: Mon, 21 Dec 2026 17:42:35 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Paul Moore <paul@paul-moore.com>, audit@vger.kernel.org,
	Kees Cook <kees@kernel.org>, Chris Mason <mason@kernel.org>,
	Willy Tarreau <w@1wt.eu>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Subject: Re: [PATCH RESEND] mm: unify get_cmdline() and /proc/pid/cmdline
Message-ID: <aylI6-6RnJRIuQbD@kernel.org>
References: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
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
In-Reply-To: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>

On Sun, Dec 20, 2026 at 09:26:08AM -0800, Chris Down wrote:
> get_cmdline() and /proc/pid/cmdline each have their own code with its
> own nuances, despite largely doing the same job.
> 
> Unfortunately this has caused some divergences over the years. For
> example, /proc dropped FOLL_FORCE in 2016 and started passing FOLL_ANON
> in 2018, but get_cmdline() didn't catch up to that until recently. The
> two have also come to disagree about tasks that overwrite their
> arguments, as setproctitle() does.
> 
> In terms of archaeology, commit 21a6457a79a0 ("proc: Update get
> proc_pid_cmdline() to use mm.h helpers") made /proc call get_cmdline(),
> but get_cmdline() can only fill one buffer from the start of the
> arguments, so commit c2c0bb44620d ("proc: fix PAGE_SIZE limit of
> /proc/$PID/cmdline") gave /proc a reader of its own.
> 
> Let's move /proc's get_mm_cmdline() to mm/util.c and have it copy to an
> iov_iter instead of a user buffer. /proc/pid/cmdline itself doesn't
> change.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---
> v2 at https://lore.kernel.org/r/4e25716adf168f4c59dc0ef1d2caa889f1b4e1a2.1796349991.git.chris@chrisdown.name
> 
> v3:
> 
> - Send independently since the other two were merged
> - More comprehensively list the changes (David)
> 
> This is based on mm/core's for-next, since it needs "mm/util: don't let
> get_cmdline() stall on file-backed arguments" and "mm/util: drop
> FOLL_FORCE from get_cmdline()" from core-7.5.misc, which mainline doesn't
> have yet.
> 
>  fs/proc/base.c     | 133 ++--------------------------------
>  include/linux/mm.h |   3 +
>  mm/util.c          | 173 ++++++++++++++++++++++++++++++++++++---------
>  3 files changed, 145 insertions(+), 164 deletions(-)

-- 
Sincerely yours,
Mike.
