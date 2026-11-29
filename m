Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795931498;
	b=ps2RKA9Pu3rM7XhTklBvp2PmYjm1/2vrxPp1ipqfg8Z3z4WUcVWYnKxKDf/i5RIhOJl4
	 5rgrFFQPpAxuziOrdwzHn6HCskirKCHz4iiquneZqa13JJP/av1nvWkXGsZGNWcFw9Qrw
	 aMU3HIhXMoqW0hWcz3yWjCkscZhqaM15ti8AyGcancAoFHz64pt57lcQscT5Vk0tTo2QD
	 SZgeoqFQL1/ihcgH7e8ahEeC7dUh6CEpSp1IEXwij5aqvK0oVDCjVRYL+41xQDNZ1Wt49
	 foTLCltdzBjyz8a4J9OaPoomDF3DOtNu7FsFda1zGXeZI/jqY5AJZW+eKZySCymyUdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795931498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=fDiJt3Qa2qkK9peHAViHxCJNzh/Hj0uhNvgw/EOhWBw=;
	b=V4yCK0qz1IcHqIfJRa7jBqtsutYUlVVNZHLccIukkKXHfCINvMduha+z1yPUzG6HITwa
	 9eNxJobCkcMd02kBNQyzY24QzPWG0FMUa8awpQu7hAgc8qVtKbqKmXHQqCABCE8Vb+w6k
	 SJFum8ftfmXPew12cNMFLM+JyiLJRYVSCvWSSFtv5FuGorxQDPV3IKNOl6NM7cyhIAW4L
	 snwHZUAVQGXZMVL5tzWbNUaauZALPOD6+JhoPjxf7NBe6zaLcQCu9q2vMklgVKV/r4t3R
	 Nbvt/rQB/YC1WnQ8pBRMOE864VNTD9w13AtxvygIsFUswc++jojgK5l2ac9WGzm5MEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sTE+WWsa;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365C0606A329
	for <audit@vger.kernel.org>; Sun, 29 Nov 2026 05:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365C0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sTE+WWsa
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-675617e81f9so10708639d50.3
        for <audit@vger.kernel.org>; Sat, 28 Nov 2026 21:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795931497; x=1796536297; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fDiJt3Qa2qkK9peHAViHxCJNzh/Hj0uhNvgw/EOhWBw=;
        b=sTE+WWsaX6Se7doQb5sLiUplvrgSidgOqPJlIgf5mSSRqumspoNukl0KIlxQEOjh84
         aFodLAwfjuEqmSKNwaD/nr2LINXpYMD19ahUyBL6yIryGYm26CYgzbmQGPPZEhrrQtl6
         jFYC4COiOx8VSjCCuidVa7GoWpuAqqvaaPjeU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795931497; x=1796536297;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fDiJt3Qa2qkK9peHAViHxCJNzh/Hj0uhNvgw/EOhWBw=;
        b=jV3KTSZrMZdQQZUaLdmNEE19+45XGaX8iV9NkVQH20divvb5VRHCsoXxZW+4JTWnXx
         9NH7sTErU8LhdYx1xWX7bH/ujH1oj+yCRvUXGmjvL71jn0RrHZIKsCGPUu3fxixLWMx7
         QBHdbeFqVVuDtGrBBMH5BG4ndyHfkrMqP7MkDA39u+5STAcVEr86VOrlf9yWcwdeEO3P
         BmPuX8W/ldhiCWnOnfiGDaivRW5OxXg0Dday+alUuMdad4DANvj5eMuGFazwJZxVeIHe
         xGJEhJ63X2lyRIC1VrMZGddvUCCBGhJQ5yHg19sACjNkzgKMOvwme6cmAorddPMrFr/C
         thiw==
X-Forwarded-Encrypted: i=1; AL+hErFYQI7GliVKbRgak9L9uAa1401QxgrR2eK/FtSeau3EjV6tkg+v+ocsnWFcagUNrVxOVIGAAw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8j4qdkZ7DzrHaaVn2gayxLeUIu9GpL3hkh1tPpvL6CgouZKPe2
	MDXZBuOosmZyeZuCvPcv1cPZoJp989aL58VMZknbr4xFQs05d/yUncZw1ktr5E2SBjA=
X-Gm-Gg: AZFdTZe/A7jznIlGSds+BdkF2lBWilXEnSpdhed5Wt0p7Vpfoc6TVpr+9E2GUYKKYeW
	pf0ksK/Q5ca8Tiwv3Lt0Y08ZJ3Bbn49fEDNgFBOqFVMi7TUtH6ydduLebs0ZOKWqZg++ZIXJmel
	afkYPVA8R529SrSi6ElgoPe9JROQxTCToxqEQqCIpalYbo86vK3wBNUOCWDtZ/I2RZbNQU79lil
	vHz/r98WJFDpWF3wkvMoXlw6N/iT+6OjCxPVyl9a5IfA3bjrbLEE2hXePi2VfJ5cTzOcZczqQc0
	kxgk+J02KXzEAxil8g+/OkQKZ6/zSPdWTa/AoRJFDaO32HzE3y/rwj6nh7WT9jn29xmBCaZTNYa
	D9jpssoS+JMDpT0lFLdtLiEGX9fWvVcreMl4N1Gdf7FBIjpjApMCqSy9u3QWLFrVQCyZQU/GHkt
	dH4X1JbxQNUjbpf1TGJCezCOlY7aP5P9M+a8itNbqDh3pVyuwxIuVYRszny8Q8VD+Ja0Ppt+7vh
	/+ikIKyAJkzW3+UsKceVNvZfrqsoN3xtihtjNLjnBmLg9pWfEVCUK243ZbtlaZ9Q7LnmOMJfOZF
	q1uGXzyaZ3zD3FwLRvkfF44S6XqaAmTlaWfk0Pu/6ZIJ1UqYGDSrxp+egSt3N9nchay0L5keuDG
	iEeLmJLD7bWCR2lTEap1TBZAbMfwN11+Gst7K0YFvcKV3Q5G4Q98w4avZxL2f4PACJWS2mhuFh0
	A4ykdrKZfaCg29Hs6cpxNctFIhNYKuDZcDZV4HFARj6mmXi45zFJx5TiOdBK/i7JM6Nwm5WkOiM
	vtihzZKt2laNKWn8ErArLnHm7b5kdtcMwX3OQG7UKh0
X-Received: by 2002:a05:690c:9b01:b0:8b4:e2dc:3f18 with SMTP id 00721157ae682-8b5203294d4mr132989647b3.3.1795931497187;
        Sat, 28 Nov 2026 21:51:37 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202fb0a2sm111392567b3.27.2026.11.28.21.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:51:35 -0800 (PST)
Date: Sat, 28 Nov 2026 21:51:33 -0800
Message-ID: <3b7ddf9df487575f1fafa7c35d8653ba0181329e.1795891579.git.chris@chrisdown.name>
In-Reply-To: <cover.1795891579.git.chris@chrisdown.name>
References: <cover.1795891579.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] mm/util: don't let get_cmdline() stall on file-backed
 arguments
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
    audit@vger.kernel.org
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

get_cmdline() reads a task's arguments with access_process_vm(), and
in the setproctitle() case reads on into its environment. Since
commit 7f7ccc2ccc2e ("proc: do not access cmdline nor environ from
file-backed areas"), /proc/pid/cmdline and /proc/pid/environ pass
FOLL_ANON so that they only read anonymous memory, but get_cmdline()
was left alone and still faults in whatever is mapped there.

The task decides what is mapped at arg_start. It can mmap() a file
over its arguments, or move arg_start with prctl(PR_SET_MM_MAP), which
needs no capability. If that file is on a FUSE filesystem whose server
the user runs, the read blocks for as long as the server holds back
the reply.

That matters when the reader is somebody else. Yama reads the target's
command line when it reports a denied ptrace attach, and the msm and
etnaviv drivers read the command line of the task whose job hung the
GPU from their hang recovery path, msm with gpu->lock held. So the
task that hung the GPU can also hold up the recovery.

For example, take a FUSE server that waits three seconds before it
answers a read, and an unprivileged task that maps a file from it and
points arg_start there. When another of the user's tasks tries to
attach to it and Yama denies the attach, ptrace() takes the full three
seconds to fail:

    PTRACE_ATTACH returned -1 (Operation not permitted) after 3.002s
    ptrace attach of "FUSEARGS x"[109] was attempted by "/tmp/cmdtest file /tmp/fm/f"[110]

Let's pass FOLL_ANON here too, so that get_cmdline() reads the same
memory as /proc/pid/cmdline. A task whose arguments are not in
anonymous memory gets an empty command line (audit logs
proctitle=(null)), as /proc already shows it. The task decides what
its arguments say anyway, so this doesn't let it hide anything from
audit. With this applied, the attach above fails straight away.

This doesn't help device mappings with a vm_ops->access handler. GUP
already refuses those, and __access_remote_vm() then falls back to
->access whatever the flags. [1] stops that fallback for FOLL_ANON,
and with both applied get_cmdline() no longer reaches device memory
either.

[1]: https://lore.kernel.org/r/20261122-access_shite-v2-1-808d8d2aa700@kernel.org

Fixes: 7f7ccc2ccc2e ("proc: do not access cmdline nor environ from file-backed areas")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/util.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index 338f259b0035..c250aa088046 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1048,7 +1048,8 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 	if (len > buflen)
 		len = buflen;
 
-	res = access_process_vm(task, arg_start, buffer, len, FOLL_FORCE);
+	res = access_process_vm(task, arg_start, buffer, len,
+				FOLL_FORCE | FOLL_ANON);
 
 	/*
 	 * If the nul at the end of args has been overwritten, then
@@ -1064,7 +1065,7 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 				len = buflen - res;
 			res += access_process_vm(task, env_start,
 						 buffer+res, len,
-						 FOLL_FORCE);
+						 FOLL_FORCE | FOLL_ANON);
 			res = strnlen(buffer, res);
 		}
 	}
-- 
2.56.1

