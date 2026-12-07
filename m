Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641720;
	b=Rd7dirN8/dUecVfeRXDeNEUC4zpWc7BoAQ8fIc+FAnU7aHC8rinxDoqXf9DktYCzZ6kX
	 tte8sfmJXs7ZSP7XhhsSuV8zN1LcxLXdxGDsDTu2Ci6VSwTu45+4HrgA1qoq2Cf1odcMM
	 E2dRB/e55+hZ6Gqv1k2ltC1vTjeeUM8xsThlP75rRqcC56PqqPJ0JWrCbPKbr1sA+kdKO
	 NUAAMGstkSLg5agNb6U53Q9WPJU1SVYfvyMuo9bUQ1VwIkAV1uV3xoodKPYqzYhDY6WgD
	 F1tqesoTjG+3tz4BpzdrytN3Gc/cdBzuZCaT84ltYEwcTWuPgdBFDKuUt1SiOuqWjfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641720;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=D95pAjRRKm0GuKzl9WKrBrI4LDLO1EOz8hwjanF04ZM=;
	b=X15PSam/Fkcq5nUYXxiWIa4XOgzksaKSQN7nKkL+yWg5rMTzyYjKjf8WCBaVHEUfuIOt
	 /3Iq0fQvucjAZNDXK+CDoxcYAfQIasrOq+uEA0ngWfwyfijrv3enj/hxGsfRkXButfGkZ
	 9DIPAeuO8S+r8uovtRN63EjvNkXnoP3mL7efitOo5MeLPf2jPt7rW7sxhRMUiWY1X8i9C
	 eSf4RpYvjFREHSLNe0GT6SGL9v2yn3M1e+dKkNz0KhI4HKQM/0rVtQ+mTRwGLp3nCyZVO
	 EAKY5vYB39KXwm6KJvuL8xK00sgxJb5MkIb9OdkenpUM71x05HcXZhHV/uXlGGiY2YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtyv4WB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E055E606A31D
	for <audit@vger.kernel.org>; Mon,  7 Dec 2026 11:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtyv4WB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B5A71F00A07
	for <audit@vger.kernel.org>; Mon,  7 Dec 2026 11:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641719;
	bh=D95pAjRRKm0GuKzl9WKrBrI4LDLO1EOz8hwjanF04ZM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=dtyv4WB2D2wJHAQ6GVC74hPybksHsQ9GlNvaa1bSJwYWZQfYlRtAA2C9zK3XPlqPR
	 J68Ms348Av/7uHWUlgUbBw0/wzlvm3F7sFcmbzFFFBhW2tMRYz+VmaV02Mxdwdjutl
	 wMsLAOfw8aeI2bly6rXDIOLC/FfsEPVUE09ybPTZ82/lymohypI3NF6sipLHhVaImr
	 H7CpUNpvioGaDE9grAwTsqtykG5NlRmiZXh1qUUzIeMXhc8te9TVJrZWKJN2QNUhgA
	 AVuz1qgYxEtsGPUcb01fcpprPKICh5prJIUeIGJ8duDweKjkOQgVP3JXgZcgujvkDY
	 ZWK5GPPNK2J5g==
Message-ID: <sashiko-outbox-253856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] audit: fix exe mark UAF in watch and LSM rule updates
Reply-To: sashiko-reviews@lists.linux.dev
Cc: audit@vger.kernel.org
In-Reply-To: <20261207105024.1381315-1-maguicai@kylinos.cn>
References: <20261207105024.1381315-1-maguicai@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:08:39 +0000
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] audit: synchronous synchronize_rcu() in audit_update_watch()
  under VFS locks
- [Medium] audit: per-parent synchronize_rcu() in
  audit_remove_parent_watches()
- [Medium] audit: holding audit_filter_mutex across synchronize_rcu()
  stalls VFS updates
- [Low] audit: duplicated exe-rule teardown loop and redundant
  call_rcu()
--

commit 67ca8490de48849151ec0f64d50d3f82417ef24a
Author: Guicai Ma <maguicai@kylinos.cn>

audit: fix exe mark UAF in watch and LSM rule updates

This commit defers dropping rule.exe fsnotify marks and freeing old audit
rules in audit_update_watch(), audit_remove_parent_watches(), and
audit_update_lsm_rules() until after a synchronize_rcu() grace period.

> diff --git a/kernel/audit_watch.c b/kernel/audit_watch.c
> index 28fab822ca0c6..028c8628f905f 100644
> --- a/kernel/audit_watch.c
> +++ b/kernel/audit_watch.c
> @@ -241,6 +241,24 @@ static void audit_watch_log_rule_change(struct audit=
_krule *r, struct audit_watc
>  	audit_log_end(ab);
>  }
> =20
> +/* Drop the exe marks and free the rules after an RCU grace period. */
> +static void audit_free_exe_rules(struct list_head *exe_rules)
> +{
> +	struct audit_krule *r, *nextr;
> +	struct audit_entry *e;
> +
> +	if (list_empty(exe_rules))
> +		return;
> +
> +	synchronize_rcu();
> +	list_for_each_entry_safe(r, nextr, exe_rules, rlist) {
> +		e =3D container_of(r, struct audit_entry, rule);
> +		list_del_init(&r->rlist);
> +		audit_remove_mark(e->rule.exe);
> +		call_rcu(&e->rcu, audit_free_rule_rcu);
> +	}
> +}

[ ... ]

> @@ -316,6 +335,7 @@ static void audit_update_watch(struct audit_parent *p=
arent,
> =20
>  add_watch_to_parent:
>  	list_add(&nwatch->wlist, &parent->watches);
> +	audit_free_exe_rules(&exe_rules);
>  	mutex_unlock(&audit_filter_mutex);
>  	return;
>  }

[Severity: Medium]
Can calling synchronize_rcu() in audit_update_watch() stall VFS directory
operations?

audit_watch_handle_event() invokes audit_update_watch() synchronously from
fsnotify() under fsnotify_mark_srcu while VFS paths such as vfs_rename()
hold parent dir->i_rwsem and sb->s_vfs_rename_mutex.

Every create, unlink, or rename on a watched file with rule.exe set will
now block for a full RCU grace period while holding those locks, stalling
unrelated operations in the same directory and cross-directory renames on
the superblock.

Deferring audit_remove_mark() and rule freeing to a work item scheduled
from a call_rcu() callback would avoid blocking VFS syscalls.

> @@ -326,22 +346,25 @@ static void audit_remove_parent_watches(struct audi=
t_parent *parent)

[ ... ]

>  		audit_remove_watch(w);
>  	}
> +	audit_free_exe_rules(&exe_rules);
>  	mutex_unlock(&audit_filter_mutex);
> =20
>  	fsnotify_destroy_mark(&parent->mark, audit_watch_group);

[Severity: Medium]
Does calling audit_free_exe_rules() here serialize teardown on unmount?

During unmount, fsnotify_unmount_inodes() walks each watched inode one by
one and calls audit_remove_parent_watches() via audit_watch_handle_event().
Unmounting a filesystem with N watched parent directories carrying rule.exe
rules now runs N sequential synchronize_rcu() waits.

> diff --git a/kernel/auditfilter.c b/kernel/auditfilter.c
> index cf91ba6f3617b..0eaeae9fff7ab 100644
> --- a/kernel/auditfilter.c
> +++ b/kernel/auditfilter.c

[ ... ]

> @@ -1451,11 +1453,23 @@ int audit_update_lsm_rules(void)
> =20
>  	for (i =3D 0; i < AUDIT_NR_FILTERS; i++) {
>  		list_for_each_entry_safe(r, n, &audit_rules_list[i], list) {
> -			int res =3D update_lsm_rule(r);
> +			int res =3D update_lsm_rule(r, &exe_rules);
>  			if (!err)
>  				err =3D res;
>  		}
>  	}
> +
> +	if (!list_empty(&exe_rules)) {
> +		synchronize_rcu();
> +		list_for_each_entry_safe(r, n, &exe_rules, list) {
> +			struct audit_entry *entry;
> +
> +			entry =3D container_of(r, struct audit_entry, rule);
> +			list_del_init(&r->list);
> +			audit_remove_mark(entry->rule.exe);
> +			call_rcu(&entry->rcu, audit_free_rule_rcu);
> +		}
> +	}

[Severity: Low]
Can this loop share a single helper with audit_free_exe_rules() and drop
the redundant call_rcu()?

Both audit_update_watch() and audit_remove_parent_watches() already detach
r->list on every path, so a shared helper in kernel/auditfilter.c chaining
on r->list can serve all three callers instead of duplicating the loop.

Since synchronize_rcu() has already completed after unlinking the entries
and audit_free_rule_rcu() only calls audit_free_rule(), the helper can call
audit_free_rule() directly rather than scheduling a second grace period.

>  	mutex_unlock(&audit_filter_mutex);

[Severity: Medium]
Does audit_filter_mutex need to stay held across synchronize_rcu() here and
in audit_update_watch() / audit_remove_parent_watches()?

By this point every entry on the stack-local exe_rules list is already
unlinked, and neither synchronize_rcu(), audit_remove_mark(), nor
call_rcu() requires audit_filter_mutex.

Because audit_update_watch() acquires global audit_filter_mutex before
checking whether the dentry name matches a watch, holding this lock across
synchronize_rcu() stalls unrelated creates, unlinks, and renames in every
watched directory across the system for a full grace period.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207105024.1381=
315-1-maguicai@kylinos.cn?part=3D1
