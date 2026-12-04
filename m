Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350690;
	b=XxOkiCJSWcPPBxp+9JETmKLwjrJI7J7BQJ7Q9I7zdO72YeYKM+R6hz8Ffb032yY4Fqpm
	 EjoQkfr43LlKsnu1X1rHzC+u6Rodri8NzgtNzuCoFb8n8lhrZe8aXPNscudxsGhxtQQvE
	 +osnUsIJJLUaFH9+bT8dAU/ChgxmKRGTzEEEoFWgQi9aFEs8/9KaaYfLfySVVN2hkaUBj
	 mJBROwMmtzJALhX+COe9NK+bMEgn0Nihj8zEJcSUzW8WT1AXi6BF+Fa1LI9lgF7HhZ2Ui
	 5pVD4NRqXxK+Qsv16aZxNX0t+BNSVgCxmG/tbgMFBB+EfFeQ4aMRkZbPr48vLYVuF8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=lskAjMt02yDOboEFb7ii4TTd4T+LDvnNAY94zqfInSI=;
	b=G7fst2yHY2xgT1yO/cOlQaWZKrvVIKehJo/8MS4rUnxtR/kU50uO29z0uHT2UFWGgwMq
	 nfpy6opS5I4Fy9w75WyHU6AuQ5TNHia7PTdoKGpvV7ILYHiZuZxVRWOAEpOFEkWEmNluZ
	 SAMisY+HEZReuEMeLDVBb4+0YyW8XQJQmrAF7XzGY6qQKk27rb7eSjVqdFXRodWDfIr7t
	 cCetrgVbjo79qZmJbtKJwyspvqdf3wKWTiPRtPPAApcSXdnPtkRdKjcGnePpJrAQP/ACq
	 uangq7qXvT6mj+T7s0g6K5sKoOC8uWy//VTT+sWiYJyeSp1xSGr+45eoM+I+4uLvjFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=exUUlRRB;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFDA606A687
	for <audit@vger.kernel.org>; Fri,  4 Dec 2026 02:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AFDA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=exUUlRRB
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so3636387b3.2
        for <audit@vger.kernel.org>; Thu, 03 Dec 2026 18:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796350688; x=1796955488; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lskAjMt02yDOboEFb7ii4TTd4T+LDvnNAY94zqfInSI=;
        b=exUUlRRBwN60jUxLWQ/EONLhbY3DARgamuH6rYte0EF+TsEvpXAbhzGIDwZ9oSdKnz
         r/KQbDBg1OJZjZaDEjtk0hGmGbK2OUaFw8OPnpOfkZN7gEzc/rzYvXKl2FVSsr9KfLFa
         xvvyZmXavbPPTzPgraRRot10G7XoadFO8tHEU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350688; x=1796955488;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lskAjMt02yDOboEFb7ii4TTd4T+LDvnNAY94zqfInSI=;
        b=o1AVo+0WHb0uUADY1Zs2AinKO1aD43FGKdatIjW1JGNYBrB0Fy8r7ru6m/N0kvAcpl
         hrANbrj73zJue4xReE5aZNM8WVRZvwXMcAw/k9kOV7ylTe/3pr+1OR/hlbetEteHd5ex
         S+NPL0oHDqd/CsKBLx5YGC8ZRR9cHEwGufHq2JQqRjyKdTjdUSQgv9kn5JHzVQL+ByQD
         xFLtdwnofnnlooWWPC4EPXUEpZwRRpQzwjqs5NYlL6gxa1F1rSEF0qdK/8iyqhmQRJhj
         h1NeqjT4ok/GZDgLHdMzqxgvFgScoZBqPTGdyWwB5lw0TzeqWXjg+eTEJqGBPpJrlD3D
         E6Pw==
X-Forwarded-Encrypted: i=1; AL+hErHmZDXflMcsbl6z/XYJDFHO2USTPIvOw6dIJIV0zvxihfFrSPszb1uGiu3VHmBVfCrHaei/cQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/k9tK6K443tVDDB+NpkicDiUecVJ/W+g4GAaUdXX1b6Xyy80Em
	o4aQWvTk6POI7ExAOqTM8sq8W+zcHXerBco1DnW1hKfClk+BoVeiAORgAo7mfYaIrZs=
X-Gm-Gg: AZFdTZeEUtL17qoEdZpJgeRlMPmU/cOVudSDwDHv+AuDW2Gioa3qc3b/zEvNEkQRI+d
	QOp/fEtZwHymrbTmA46RZNkF1IidcRLUR1aqz794NxTREKbTJkOJ4e4UogwpmcWGEq9J/paz4mR
	ZkCKSYN/b3CoOx7euPb7N8EkG67AP/xDiDI/Y+GUeX4Ms28kp09dkSJX5fxI4Pr3OKRX1CQQeGq
	739yJParYyK7gDWOifbgukFHu1oOIqQ/7wlSEV2IbJZA+JOTs75kQIpCIEbZeynSlJc6XrhJStM
	naRqOMIkO65ZdKrzigC9EKdwGwYGQHiG5FTwax/e9TDqXb08Xw6dluowxkSeOgNHB3iskr5TveV
	KpY6C6rMECakX6dh3+U1epgCTFybrED15eHuraaDNIRElim/pU6FgYKEVMqNGFZ6BrPv4U1yUE4
	BXjHwDW84XA7V69FSRwzIzp5Xs7OY83nQ9NeNVvlkIyLVcxUFCebM/JIjMIa/842Th0yVhao9FG
	f2lP9TylmuOFx32bmGLi51X4QFDbJCyrzqYEXcwXEPKpflvuLg8arDmBao5fyFSIRaPmGWSxOqI
	xULMyu4vZhr5TkKl7jEEHtejHsMNqW53fglpzOEQOTgIGW0H1sZfcYHqgL5R47Wu22bm3DJH/g6
	EvurC1ysRE3vT4CFYwver+fvzoptVDLmIFboMv9Uqid/zEFYneIYVBx3lHgi23nZ4OovhbVxFU5
	7QRWoSOK5oG40OD+m8SqMg2zD0dUXhv0QWueAaUdNGVw64JBpy1u+pmoEltaHl9ezBaonkDLZaV
	gZ27sDhyr5/EfYhv3TylPE=
X-Received: by 2002:a05:690c:3608:b0:8b0:df71:44cf with SMTP id 00721157ae682-8b660662a9emr5060777b3.15.1796350688133;
        Thu, 03 Dec 2026 18:18:08 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d5c3d3sm3868687b3.22.2026.12.03.18.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:18:06 -0800 (PST)
Date: Thu, 03 Dec 2026 18:18:04 -0800
Message-ID: <13002a6c2eb14ec996c921acb97dcb8ef28d7cdc.1796349991.git.chris@chrisdown.name>
In-Reply-To: <cover.1796349991.git.chris@chrisdown.name>
References: <cover.1796349991.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/3] mm/util: don't let get_cmdline() stall on file-backed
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

Since commit 775abaa42585 ("mm: do not call vm_ops->access with
FOLL_ANON"), this also keeps get_cmdline() away from device mappings
with a vm_ops->access handler.

Fixes: a90902531a06 ("mm: Create utility function for accessing a tasks commandline value")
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

