Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785730;
	b=PxPEKjlxYLa+FRY3SPeB/3gBHcfOjOViugO9j7ry1ClJBNvUnk/3RZ7Hp6smL3PWV66S
	 +9AJLzCfK6kXL18+hXXPuiFr7nle6dMZnG4SQVGkR3atOLGYtruZuJpnvltiNbj601iLk
	 PhszJl8dvfwKS8lcPwJJxQnK5uXTnfCN2l0YeWmsSIzvbTCDanSP3/FS1pK2irTlR6jFL
	 SKCMLOaJHf099S7FnF09Mg4JJPtW6rvlNFB/JDzMDdkJHxzWAqOENM70OyweQjlSDx4Di
	 NHX0RQ6laJZDbN1ZuVKi8EhOwuDOK9K8RZSfRJOjWZc+ThbRvDXWwiMBl60hs1N15Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=LuOfJxzaosC/oNVbLdNckqmvcnPyBanAogC4Z/a8ZJE=;
	b=UR7VpOulttBDgt1WGQ7kNAUi0BgjfoUuhyOSO+yt0ks7SVlQeLKbZQnHnu5QcTNenPbu
	 nYC7uSBHjbb0pZCD6Ukfs+k+7rxwyF389GvaMrk/QVmv89P3x1p0ZRluZ8nhSE/5gs52l
	 NPwjNlWc0cb6CMiKH7F7TUDEI4HKvJzHA0YHpAwf5G3xVFzVwHNImTFdr1RNY8aTiPmed
	 /378NM3WWzTCqeE6R+MkOjvFdF31Ht/IyRvCh418Z0FSayIKFAKPZ5ra6WypGtnrFtmyu
	 uR9n8I0A+sfR6ADFCjLOY9YfyaW0H9snDZjVJNL9fUTFQKVQLuJ9As35JD9bjPFogZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=UIaaqTst;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841E9606A33A
	for <audit@vger.kernel.org>; Wed,  9 Dec 2026 03:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 841E9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=UIaaqTst
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f2f2edb19so51245885a.0
        for <audit@vger.kernel.org>; Tue, 08 Dec 2026 19:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796785728; x=1797390528; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuOfJxzaosC/oNVbLdNckqmvcnPyBanAogC4Z/a8ZJE=;
        b=UIaaqTstM/ODohnoVGYJxR9TxlyfaB/hZz98TyBNL0bsTQ72VbvQm206Tooy80ClKr
         wImJk+iqT8jCZibyazfcvl4X4iOkOjbkvxS04XnhvftRGi9FL+ycRJ9BrCjoBeCXCPer
         oLAQ3hgRSvjFNFYuTJKxkkN125DLjT6jraCNk4n39Kl3Xs0YYHlrnxy2U0zq8e6Tu7nR
         Aa+hYo0R2BzrKzEsEMlizsOmMZXfEfQmha1Lh45X7DYn+RVqdUXeCU38hpJDAkMgz5XO
         p2gH2IFxxkIcZLsNYApHkvh5pm+HO0SroVYV2ELMs9wpgmmgfdLVs9C7xAr5PH+R+zB7
         4b7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785728; x=1797390528;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuOfJxzaosC/oNVbLdNckqmvcnPyBanAogC4Z/a8ZJE=;
        b=BozQEiwMojam3QhwAzlswTlYaWPhQz/VX2s6Tm7zcPCvoyYlpHonCiYTWTrK/3gIgT
         Jr63+u3eS66gwPkcpUtm5KfYiNScSI8o85G+qXK/EtSJH6GqRhq1XDvZXsmjNfUh5mSo
         JJeT9lJnsqwIxQa6hMp+VcIlQVheUi7pWI2B2HJILbYgycEYrXIBSiib0Zaa4YGNcwud
         /QmrUo17sB/DcHmZUmYehd2zTkRugQZ/cxdoXlT1q6B61JgCjEza9erOfKMjDH/G60M1
         7ja3LUEQtCH0X1dHVLsRo3OIakCyMqNW7IojMal+dMpeluiqb0wi/R5aGKs+X0+QbE96
         wV0g==
X-Forwarded-Encrypted: i=1; AL+hErEFsAZahLffd6go0VRro7h5n4TBGJapC0O+xhjBiPLGX+C05ujD70gQVeKee06FwMjOFT/PIQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8sggM8BHW9ZKfcdk4gaYyqfI2TdrfyEo2tNj0WiFgH4549e5nn
	5uqyBZs9X2aZNov3m6erKZBdrzVshSGGAuhkY3SC1CxENkDO7WVaI4rmBXa6dSvPLQ==
X-Gm-Gg: AZFdTZdqHIDIfxfYU3O30yTkikL+PtAmfPpATUXlfJEQ5ffN1IyDaA7CvaZNDa8DOa9
	L2NBAVHuW4yzGPMuQjzk1hQUQng6cW111bc7prS/eIsIscm0ZkkgFxBgZs5ozns93emIOHehuax
	x9kWvGVPea1/21AHTC7MLLWqNnxH/fQU499L73V6NYvshOdHR9afLg75BREpCrdTQq4+UNx/7dc
	Eu/7izyJoCGKkxHZomMG5lw+IJQlI6mwaniE08oTLVrdheBpcvFHHicqkOJNbhq8CDY14DK5MPn
	CwE4EY3zsaCc2LO7E3xFaAw5ye8vz0lV/q++FYuKgGlKwJbW4YCuG6rXgDrbXz95XRsrtZ09Juh
	aMam5kYh09cA2bXCreLgXkzEr7g0s2UKzHzNzpK4D4XMt4cgQ4xtzyCrZ1S4UYJBx+INA4Z6HZM
	WCDdwwqpwq37C/jdqDT7FnR1sPeql533dGMiVJzMQqCvIiOWKCmgmCQucQkDAJJd1a/glpC19nk
	S6GN1guJjNbgumn/hwri1aszEJXlyMGb3bwvo3YyLDJLNzNJ9DoUcNMCuuMq+GkL1MHIhBYMNTJ
	JJLC+s5z/458gKxwdUXc2L3KxHTRJm+wbCwzPWFzpf6giEtFpAHdkW7onawLXXtrpAN32rJP3B/
	HZX+wYD5fP+DSkZnG2dPfhXAZioxOkQ==
X-Received: by 2002:a05:620a:1b87:b0:93e:90e0:d2e3 with SMTP id af79cd13be357-94ac2e84136mr255711585a.39.1796785728434;
        Tue, 08 Dec 2026 19:08:48 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac444e900sm74131285a.32.2026.12.08.19.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:08:47 -0800 (PST)
Date: Tue, 08 Dec 2026 22:08:47 -0500
Message-ID: <d719a3f935bfc6ef01aa3d85359f9c66@paul-moore.com>
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 
Content-Type: text/plain; charset=UTF-8 
Content-Transfer-Encoding: 8bit 
X-Mailer: pstg-pwork:20261208_1847/pstg-lib:20261208_1629/pstg-pwork:20261208_1847
From: Paul Moore <paul@paul-moore.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>, Eric Paris <eparis@redhat.com>
Cc: Jan Kara <jack@suse.cz>, audit@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] audit: use rcu_access_pointer() to test  inode->i_fsnotify_marks
References: <20261202181412.4163569-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261202181412.4163569-1-zhangjiayi1014@gmail.com>

On Dec  2, 2026 Jiayi Zhang <zhangjiayi1014@gmail.com> wrote:
> 
> handle_one() and handle_path() test inode->i_fsnotify_marks for NULL to
> skip inodes that have no marks before they look up an audit tree chunk. The pointer is an __rcu
> pointer that fsnotify_detach_connector_from_object() clears with
> rcu_assign_pointer() when the last mark of the inode goes away, but the
> tests read it with a plain load. syzbot reports the same race on this
> pointer in fsnotify(), which does the same test:
> 
>   BUG: KCSAN: data-race in fsnotify / fsnotify_detach_connector_from_object
> 
> The race has no functional effect: the tests only compare the pointer
> with NULL, and audit_tree_lookup() then searches the chunk hash under
> RCU and finds no chunk if the mark is gone.
> The plain loads still let the compiler tear or reload them.
> 
> Use rcu_access_pointer(), the accessor for testing an __rcu pointer
> without dereferencing it.
> 
> Fixes: 08991e83b728 ("fsnotify: Free fsnotify_mark_connector when there is no mark attached")
> Link: https://syzkaller.appspot.com/bug?extid=f968afcac117a84b7f14
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
> ---
> The syzbot report (in moderation, not sent to the lists) is about the
> same test in fsnotify(); its fix is sent to the fsnotify maintainers
> separately as "fsnotify: use rcu_access_pointer() to test the mark
> connector pointers". This audit part was not tested on its own: the
> test program for that report does not run audited syscalls with audit
> trees.
> 
> AI tools assisted with the analysis, the code and the changelog.
> 
>  kernel/auditsc.c |    4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Thanks for the report and the fix!  While we do want to fix this, based
on your description and my own quick look, I don't believe this quite
rises to the level of a stable backport so I'm going to merge this into
audit/dev and queue this up for the upcoming merge window instead of
sending it to Linus now.

Merged into audit/dev, thanks!

--
paul-moore.com
