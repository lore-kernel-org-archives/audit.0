Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350688;
	b=kRdHI78fGlLF3PJI1YZd7QCNX9vaA0a38GKsrdNHfextlgcjY2X9OHzVJFBXelQS/nXn
	 tiBlxtZyoZj6qgtfN7gW16AQXPFgL8XpLDfhs7WXr3X8LSmxNlKHFq9Cn/NkjPIGNiy7X
	 CriBCga6fZtrO1w+gRcXtoYmyKm4ulfreiw1NBX3HbQEaGM35eFe6gHep18fv1HDW7hpc
	 7xQ6P8mNNqY2kZ6BS5Kau5iWq23/mK/Z6fFDDf63rwfshveZ8uMXANtc2o7hxe976ncYp
	 04YbZgrvYvuACkZiHaadk1ZvNPymDjvrE1RE4iwhtPJIT/PTlW21rIoZzgPpPiZwTnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=OnegfADmaTxEbPGE+f039c+8zwMwA7Jql4OQWv9PHos=;
	b=zDBq7ddfxk06sZnrq71Afj5LKzPLBKs+h4rO7jb3ed8C6+AwhUBdMFu/diJ8EF4/gu0S
	 tgmwU/nfvXqpS/pW9iFLThnc1ZbdgY7iHOXTKi38CqBH/oltPT9cagTID7hwkw28wukqe
	 8sHwRuTbfzGPv22UA2VPCjl7DNhuhcg03hqLgL/qIaVEyLE6Ft7UzMvLjj1+wXrT/lUax
	 qKYdk0C42QICBJXAzypHJ8bS1YgaBMCGcvfZJLqBV3COZ9X0c0t1vnvafUWOZ6WY8Fz7X
	 0HBUvuihzl9aL5Fo9d8t0ZuMozx/OONieDkiQZV5qZzA+2BHy6cyLyShQZat4iRTMaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iteFEPnH;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C87E606A322
	for <audit@vger.kernel.org>; Fri,  4 Dec 2026 02:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C87E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iteFEPnH
Received: by mail-yx2-f2.google.com with SMTP id 956f58d0204a3-67ec6215f4bso170448d50.0
        for <audit@vger.kernel.org>; Thu, 03 Dec 2026 18:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796350686; x=1796955486; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OnegfADmaTxEbPGE+f039c+8zwMwA7Jql4OQWv9PHos=;
        b=iteFEPnHrOgAPxXS+YjS7aUTqGhXMXWjvEcAH1akckJczcLzjxDcuA4c8I+eYef9Gl
         wYpCqOZoRBT5cWXhUzRE1OwxStTipMfVlg8ZNc7MX2Uk+LbJTSZHFpB4JXIcY3vq4I+T
         Qx1PZ5K+hqCQE2/L5sE8XhU8NzT+1mJyYu4xY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350686; x=1796955486;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OnegfADmaTxEbPGE+f039c+8zwMwA7Jql4OQWv9PHos=;
        b=Bn2b8ydmzrK9bfwxlYh3pzaMSoS6kXiloys4KsLJLv5QDdIgGlooXqxg72adWpUTxF
         YxS3omo2qpyIkw5ytEQUMVg+6LqcrxW4UFh+OjJn4nqqPLw/NgzDbcL2oV9GnVDUNG4B
         yHbUIGfpwUm1UHsRQGh52sL96e48H6tcSNskJdYBxTtuVgAAzQ8LznmSZx2Ks0WBGPle
         NgRTrN8ir+vp1tj+L/1PM7CrqH3QZZvhQnzGxhFhZxvhoYYxyH37FZeyDspkZYJbmqw1
         RO+Xgsof+uOA0wCBm1TqTP0KfXaYsEER1aiKvtb1EL1sRXZXKUbV2XE86229yNucaoYx
         AK0A==
X-Forwarded-Encrypted: i=1; AL+hErFueKnC6+2mXFY6HPWbDcF11g9fDgF0/7rUTvx0CzdJyn+tk3bD8PdmvW3LtEb6na6yRty0iQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+8HeCXCDDNiXwySxoUZ1G4aReQhKu3nJU7GK646/IXmOnx2e3I
	uY0+nJzXVobdyTgBwFQirdjPYTc5IDTqiYDSvFbc3kIN/jrXKFm+2Rp3nQgfD6PHzI1kb/dpFWL
	Phmdie31F1YsX/4gfsA==
X-Gm-Gg: AZFdTZcZ6sxdWCB1sBwW/MVqBRfZBTbeO21EsDPM1Tg6WN7J74/Z/KNnOywDk5ZuPjX
	Sb/aO7yR5pdgkXV4prTiSJ9/3O0E2lNJd7NQWQCs0qtWHn6TdjhirjORsIooVYVsq3ax3yy4PvM
	kYgPTPPHO5cQwhPAxNWJTq5uiBk8VIrgeKxJTZgj+c0B2h7oM4CyM38wfnVIRwUcs6BMhY64YB0
	re9vY8M0jZW4WY1cOh2YJaai5TMBwCsEfhOgcoh4dpBJvMSXRT+ztqrCv71DWYjpvWaJV8I3Bli
	VpEzycPvflF5B/1AJGY9V9UP8fGkcrfxjNr4PUNuSD4nRgWi0eutA7T/fSz/QwY6k2P5rZ+LqQx
	kexcHzOBoShz9V/XuzkxwJhK1ugrIZzvpN6MwGNk4encRRj7sSOmbutt5gdHVHH85IdhwLuDb3t
	zx1jw1DBcgmTyggnI19CQo+XByhhzCkjhdOS8qiE/IZFUCov15k6CB3czkBj83kFl/6AtorrHX6
	IZuc/allVoq5yUO6KDap5eqFShWsxUEirm2pNMuuT/BcGi2/jJGEMf1lYKEZTveULFYOjnhPWX4
	9fjeWI5DoL2f1/rbCunVIxuJpnaKvsT5qbUyW1MmiFxrRg3wfXmTbhFi3EULYM/5JVROTeAYCgL
	DuSUTMMpM4hEapbLTh0KrjFNGf29vZUpVeZdEH+J6UCTGv0kEjpRw0TPdKyqRjidJN4BUAirSSL
	lHewqpEifORcfIPMFpsLc/dDG5ji+D9pry9+1PXDwO72QjA3iym5YyNp4d9Q6tmNuC+36Fg3urs
	yZmrX8wW/uhJCVvX6Jby8kNibIH75jGvrKOjW5Lm7w/
X-Received: by 2002:a05:690e:14c8:b0:67d:b870:a324 with SMTP id 956f58d0204a3-67f6a3bd57amr291700d50.7.1796350685808;
        Thu, 03 Dec 2026 18:18:05 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1ba08sm459799d50.14.2026.12.03.18.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:18:05 -0800 (PST)
Date: Thu, 03 Dec 2026 18:18:01 -0800
Message-ID: <cover.1796349991.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/3] mm/util: use FOLL_ANON in get_cmdline() like
	/proc/pid/cmdline
To: Andrew Morton <akpm@linux-foundation.org>,
    David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Chris Mason <mason@kernel.org>,
    Paul Moore <paul@paul-moore.com>,
    Kees Cook <kees@kernel.org>,
    Willy Tarreau <w@1wt.eu>,
    audit@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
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

get_cmdline() reads a task's arguments for audit's proctitle record,
Yama's ptrace reports, loadpin and the msm and etnaviv GPU hang
messages. Unlike /proc/pid/cmdline, which has only read anonymous
memory since 7f7ccc2ccc2e ("proc: do not access cmdline nor environ
from file-backed areas"), it still reads whatever the task has mapped
at arg_start. That includes a file on a FUSE filesystem whose server
can take as long as it likes to answer, and some of those readers are
other tasks, or msm's hang recovery with gpu->lock held.

Patch 1 passes FOLL_ANON, so get_cmdline() reads the same memory as
/proc. This is the one for stable.

Patch 2 drops FOLL_FORCE, which get_cmdline() only has because it was
missed when 272ddc8b3735 ("proc: don't use FOLL_FORCE for reading
cmdline and environment") dropped it from /proc.

v2:

- Use a90902531a06 as the Fixes: target of patch 1
- Add patch 3, which makes get_cmdline() share one reader with
  /proc/pid/cmdline (David)

v1: https://lore.kernel.org/r/cover.1795891579.git.chris@chrisdown.name

Chris Down (3):
  mm/util: don't let get_cmdline() stall on file-backed arguments
  mm/util: drop FOLL_FORCE from get_cmdline()
  mm/util: make get_cmdline() and /proc/pid/cmdline share one reader

 fs/proc/base.c     | 134 ++--------------------------------
 include/linux/mm.h |   3 +
 mm/util.c          | 175 +++++++++++++++++++++++++++++++++++----------
 3 files changed, 147 insertions(+), 165 deletions(-)


base-commit: c6f53520f32302ea64cbcfd7cc25a31081e34548
-- 
2.56.1

