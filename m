Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452682;
	b=kf4EwZwOEmG1wylU1vggbOQhDTU6D6o+E7apioIdKRHWWHUqEdDkJs6YeyuSyoZ692Mm
	 MpCMXQx/bNHsv4sMOAHBehhcH+Bh30hb+giEAuKNKXnpsqk8r16UvAdCRA2pe/8lpfXsq
	 hlzk8itD+aS+YbirAhjkSI8AZKbR1HM/nNwkaGsM4GOVAsWTFf/2TeQ3FyLDCHAvBgpxb
	 6hDGbHEGBDmhy4+a7DwApdPlMY1aul7zlpjLUgv4ZFuhzL8b3VYfT1ce2rYSRIHeQ7FhD
	 0B9dIUfbrwmeCiZeBZ4EaqBojf/o1Wu8FTD2UmJlJPWWMtWrq2fft2xiemFx8TR4BQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QalRIaCqTPi1J6sO0MOP2ir7VtcpfsR+U9KMrKKacuM=;
	b=SUf2w2Gjxln6mxiHYARTGOstygMcv+Y6DsEsXaIC3F0USMDcn9dStCOgFdmXjzvhZbTA
	 RJ8Q58FMaE1K5us5O3NhWh2lboWvW259UQmV/zsG1jk90S9jVKLBuzL+hADIPlrYbSaXW
	 gqTUlARw+d2pOc72lC9xEpPnPOlbtAV9vKjeNWlE8pPAGC1VAAGWqvJ6u8eCtmGrH07z7
	 CnlyXjXUni3f3p/4qyeBXBF1i68Bm+ubIzJJ1p9VX0RLtnpWAyEc1vBwY8uFK1QzeAfnm
	 r301fKXmradK9nDJiAGgs3Scv+AObkjQPnaz756FCkOQ+CdarGhO6psG+gp6nyjO3BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=htp0J3vW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E1C606A68A
	for <audit@vger.kernel.org>; Wed, 16 Dec 2026 20:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=htp0J3vW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C98421F01562
	for <audit@vger.kernel.org>; Wed, 16 Dec 2026 20:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452681;
	bh=QalRIaCqTPi1J6sO0MOP2ir7VtcpfsR+U9KMrKKacuM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=htp0J3vWUn1YbacKGoyv1LSEc+Qc/sqomHkDdib31vCiaJDatBI4xwABrrNLJ3L61
	 Vy6bvbhNjKvFYpC7N85o2LK7wfJGrEzpktNuyV2dWn/HEsG/IygEg5BBImKNHHAqW7
	 VHmed+UGvC806OjOVDqQIdeQpDZvAF6v0uQmm5H2MXBkqk5eC3+MEXQ7Auyn3EjVGN
	 wz6WKFfgzUe/V/bAEd8GfZRJQzPPwOakArBBRN+mchQqUT0EgJozPTY2jhp6fqZlq6
	 FWCEp3JOMuoQcg57vZd6sTDg+2OmrHSYnhry5gjDAmoi7fxS7jrjVBQ8Xn3mB6DTg8
	 d9t72wK9cVicw==
Message-ID: <sashiko-outbox-273817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] audit: translate the ids in IPC_SET_PERM records
Reply-To: sashiko-reviews@lists.linux.dev
Cc: audit@vger.kernel.org
In-Reply-To: <20261215-b4-audit-ipc-set-v1-1-c52abc595e3f@bacik.io>
References: <20261215-b4-audit-ipc-set-v1-1-c52abc595e3f@bacik.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:24:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] audit: TOCTOU race in __audit_ipc_set_perm() vs
  ipc_update_perm()
- [Low] audit: Fixes trailer cites IPC conversion instead of audit
  userns commit
--

commit 622b8a5ca5e57a613269497baf936063abee535f
Author: Josef Bacik <josef@bacik.io>

> audit: translate the ids in IPC_SET_PERM records
>
> The ids in audit records are those of the initial user namespace.  But
> IPC_SET_PERM has the new owner of an IPC object just as the task passed it
> to msgctl(), semctl() or shmctl().  If the task is in a user namespace,
> that's the wrong user.  For example, it logs ouid=3D5 if the owner is 100=
005
> on the host.
>
> Translate these ids like the others.  An id that isn't mapped is logged as
> 4294967295 now, but then the call fails anyway.
>
> Fixes: 1efdb69b0bb4 ("userns: Convert ipc to use kuid and kgid where appr=
opriate")
> Signed-off-by: Josef Bacik <josef@bacik.io>

[Severity: Low]
Should the Fixes: tag point to cca080d9b622 ("userns: Convert audit to
work with user namespaces enabled") instead?

Commit 1efdb69b0bb4 ("userns: Convert ipc to use kuid and kgid where
appropriate") only converted ipc/ while CONFIG_USER_NS and
CONFIG_AUDITSYSCALL were still mutually exclusive.

The audit conversion commit enabled them together and converted
context->ipc.uid and context->ipc.gid in show_special() while
overlooking perm_uid and perm_gid.

[ ... ]

> diff --git a/kernel/auditsc.c b/kernel/auditsc.c
> index 552ba9f4fb0a5..ceb886742fbd6 100644
> --- a/kernel/auditsc.c
> +++ b/kernel/auditsc.c

[ ... ]

> @@ -2592,8 +2592,8 @@ void __audit_ipc_set_perm(unsigned long qbytes, uid=
_t uid, gid_t gid, umode_t mo
>  	struct audit_context *context =3D audit_context();
> =20
>  	context->ipc.qbytes =3D qbytes;
> -	context->ipc.perm_uid =3D uid;
> -	context->ipc.perm_gid =3D gid;
> +	context->ipc.perm_uid =3D make_kuid(current_user_ns(), uid);
> +	context->ipc.perm_gid =3D make_kgid(current_user_ns(), gid);
>  	context->ipc.perm_mode =3D mode;
>  	context->ipc.has_perm =3D 1;
>  }

[Severity: Medium]
Can this race with a concurrent uid_map or gid_map write and log
4294967295 for a successful IPC_SET?

During IPC_SET, ipcctl_obtain_check() calls __audit_ipc_set_perm()
before the caller later invokes ipc_update_perm().  Both functions call
make_kuid() and make_kgid() independently, while map_write() publishes
the mapping without synchronizing against IPC locks:

CPU0                                CPU1
msgctl_down()
  ipcctl_obtain_check()
    __audit_ipc_set_perm()
      make_kuid() -> INVALID_UID
                                    map_write()
                                      map->nr_extents =3D ...
  ipc_update_perm()
    make_kuid() -> valid kuid
    out->uid =3D uid
show_special()
  ouid=3D4294967295  <-- stale INVALID_UID

A task in a new user namespace can race its one-time uid_map/gid_map
write against IPC_SET to change an IPC object's owner or group to valid
host IDs while AUDIT_IPC_SET_PERM logs 4294967295, spoofing the audit
record even though the syscall succeeds.

Translating perm->uid and perm->gid once and passing the resulting
kuid_t and kgid_t to both audit_ipc_set_perm() and ipc_update_perm()
would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-audit-i=
pc-set-v1-1-c52abc595e3f@bacik.io?part=3D1
