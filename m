Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796087326;
	b=tT+nPO3325FS/lcwLs76H2MjqCfBduxMkdV6o5B81z8flus8tasRK089zEVKvgVH/PDp
	 rqdh8uKMC2H7ytAyzJrqRmdhsOSGTyFk3zwnR03girZT1HGSNYwYb6yA16vAOmMiME8I0
	 Vvc05omO5K/5DoOE4i1O7tnb/S3Pk+xhUGkNquvQ6B6h3E6gR2CEB62rF0UR3A3BiJ9lF
	 0Z/Wac1x/TSwbfxZHf10FzxYCzOP6tOj7RaEnQqz7aTlk/hLB5VkyHGHQlAizQbbk4iCa
	 VHVefeN/kK1NJaUN3chdFRNQSWGwT4lVfbyayQipyOCZQLbsgVlv+mrWtlJi2iRdNXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=asPi/WiKI7sgtcKdC6HtgzW807YfxQ2a3SRG/ILOwDI=;
	b=1f0by541vvbKzy0zXDV7Ck8M+isSvatBwwvh/m5DvK8tYIjYIQah4SKNgpdKK2I7VFiJ
	 x8+vc5EUFziLlBzmjHksT3gXPUEv+BroiiAdGuPDDl21M2p8iYGSA87+Mm/N8xxolAamd
	 J3Zw5buBZiFTcFCpwwQXiwK0xhlhmCWHv17YI3W+3dPOP3m6fxCQ1Hl4Z+7ntH2v+nQjy
	 h9eesidnpxbCHjX1Ba7Wbi1D/7iq/st5/t75rri7IqeOsGNfKxyFP0JlHQ/gx9zXkeJ6v
	 My80n2WG2BZMMfZGAcrBDoHwRzZu9f9bpc/Cfnue+ZUlLDcjN6N0EQ1q9tomtFtzEQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=SFcEaFwF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7358D606A320
	for <audit@vger.kernel.org>; Tue,  1 Dec 2026 01:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7358D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=SFcEaFwF
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so5878129b3a.1
        for <audit@vger.kernel.org>; Mon, 30 Nov 2026 17:08:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796087326; cv=none;
        d=google.com; s=arc-20260327;
        b=mSWAkeAJNDG4yqedp7zEUm/5Ud0znxtCa2ZFolkxoJYKHA1pA9iTcbzcbZl6ybyODd
         867oXtv6LAT+4aEWqcq2A8vBQN1pv0DhNS116z0xxTLLMIE6BIqUwGpNrVVM1836a98t
         pFiOnuRr6uMjttmO+DyWLmlUY0vzJEzjFaleVw98Kgk+lZ7vXXmmxzbJrMLEKTzr3caF
         QU95Ku4tru0BAT0A892OCpuFq/q+bddQiZm1gK7EaAWpgrTmO3ejKih+ql8iYdXBT6rs
         VUr9Zoq6U4G0hgTut3SrW3q1fIeXejZuExMTN1DA1HzHp7tlPfRe56BsmQYfG1QHRNF3
         WJjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=asPi/WiKI7sgtcKdC6HtgzW807YfxQ2a3SRG/ILOwDI=;
        fh=VPPzh+0TA0UtBEoAfLwoBGq+90AEFPhKN2+ErbULvhE=;
        b=rl3RRSEVS0f3HMYtBxhzuYLpgtjTiBwcNGOpi7bMgHo91KTzslC/5yiBE9loWtbjl6
         k6hplutrKobto+QrOjc0DVK0eg+uPp5axKxYeJLVSZgnVVqahZrP70Ar/+LHKTpqh5AK
         F+OSlKHMpXWOR5JZOi9rAGGinefZJTGaNoZtmLRh03hP2WtFiXkgwFs1wuh+0C1IG7bk
         GCsX6wwBSIcJc3oMaOvhqc5Oqu7XaHnZYqMOZttiakeRYcUgtMKR25Q50atoLWR3fXez
         TZtOZKqlplg4rr41/i2eCVyMPcXgCNjCeMGVcsmUYbQz2/miY/Dw3XPyfIZSjqI2aJ/5
         VrqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796087326; x=1796692126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=asPi/WiKI7sgtcKdC6HtgzW807YfxQ2a3SRG/ILOwDI=;
        b=SFcEaFwFF4qFJNq758SBD6w1J0kAjRKmTCHPvC1SRulqhDdbSteg5stNBUWCkG5Gcc
         JRUosnNTq3Ef4HXL+gULQvlDqsBB/odW49VMiUvLFohs2z+nOEMWGljkrEpXTisDUhts
         6HVR5gwkAXkYMmlki3lwvNdMX5Fa/JHx//0HFKsoNf2ajOMd/YQcakivT6YojCsrKo2z
         KIiLaNFbhDaCbMCLbdpYWwUefcAlci0BIwbdS96FDi+3IxmXLqdjVZwZz67bCSLo51tq
         q5+Ih2+j64fptPInwHxQR6VjA3wxPDUNkjLdrg5vqWUwKo6Jn3M4tfs9dZ/TjIMxSkRn
         awog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796087326; x=1796692126;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=asPi/WiKI7sgtcKdC6HtgzW807YfxQ2a3SRG/ILOwDI=;
        b=ljCNP8A7AleUzYvtnsffEzLlI7eW8JO586YfTWWzC7u1G6JgwDi9XoqmHv7v31EHpT
         jh6bcOAHmIZdYq1uQ2jeefzGZh4j9agIu1o9iHfgWSKRSSL+Ng04oaV8P+Byu/KdimlH
         wwGeRZB5sqniGIKQncM3lhnQp9pRIdXVlfoL3UZN57n6gJGb30EqbCe+rY9aRmzFoRBA
         MPhP5Ramlw9oCByp9d2L4Rid5MZjNNcuEETW5dJo68OfT2R2LQ8WoR2olKKbhuUkrIfy
         xRZLR6Hjf1gt+LoEf4mHFF1qkfHRJtII4AXP0Ka+qDeh9notuN2Lt3bj7m9VYvvz5Aux
         Z2ug==
X-Forwarded-Encrypted: i=1; AL+hErGbhqheU5BHUmAjLwfOGwefKhOqZ9qpSoFiOz4DrUviN3wjHO3/CoKkm5svW1nA7DqGWqHwcg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/7p/I+8rEJxJ2TSYO/+anNouK1YXCCzS690rtLYBRIcGBCLGeg
	IjpIoOPtiR0fvVC8mX8aJKMSzyBD6MsiFjvPN3BYGRuUlGaO9C2fPi+DTZm3fgBOImN7fqjiDZC
	D0UOoCHfLMNuFKJFWkHudUsQKkI1GnpIUnqtES0ij
X-Gm-Gg: AZFdTZd6jJ4J1+89kBImZqst/lKAZubwF15/Y95ji+Ea14y5/ROjJau2PfjvOqBGCa3
	8LY9OTj8XgY4eIvHeqUZFUUnmpLKNGGDp1YJXclkFwmwFg+PX1Jf6NvnipidYKV27MISl/fgCTk
	MzrwwdtFt1V1qz9Aq4QRSrxMYCYxip3vu3LHSzUa+VpcbNKDaJJiGDhDvJCRe+DcAN8Nyn6SDAO
	IExwSqH9j22qCAzCD884sjADZJ5ET5MeWioUccA7H5klm4QABDgUnrkZfhN0iaS2Cu80UpvXbWn
	YWhOXCitnbM3Mb4rP1RJHBrEcJ7mJ16r0W2oYqh41CnNXGq7rqe5SNRWPZecipnaaLfbsjTFAqK
	Rz/rYyP0Rpgo/75a2fEF/CvOr3mfSqwsukbiuuKK6mpLkqnjRJv/ZV7qdbE/WGLl0/Inl
X-Received: by 2002:a05:6a20:e347:b0:3e2:2234:62a with SMTP id
 adf61e73a8af0-4014c94eac3mr38882293637.55.1796087325721; Mon, 30 Nov 2026
 17:08:45 -0800 (PST)
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110122939.45373-1-jiangjiehua1@huawei.com>
 <avMXzjF9hIcTVc9c@chamomile> <b15eb6b1-6b6e-44f4-b2ac-e348a8aa5121@huawei.com>
In-Reply-To: <b15eb6b1-6b6e-44f4-b2ac-e348a8aa5121@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 30 Nov 2026 20:08:33 -0500
X-Gm-Features: Aa3M54pLV4SVl7btlSzD4znYBbWxSAQwOqWqSQVgKUGb5kV8VpzPpK-sN6utHk0
Message-ID: <CAHC9VhQpcDmim8RhVTFf==4oTsHq0aaxq8F5ug6HgnNjRDAORg@mail.gmail.com>
Subject: Re: [PATCH] audit: fix incomplete NETFILTER_PKT records and return void
To: "jiangjiehua (A)" <jiangjiehua1@huawei.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, audit@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Paris <eparis@redhat.com>, 
	Ricardo Robaina <rrobaina@redhat.com>, Florian Westphal <fw@strlen.de>, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, zhangchangzhong@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 8:35=E2=80=AFAM jiangjiehua (A) <jiangjiehua1@huawe=
i.com> wrote:
>
> Thanks for the review.
>
> On 11/10/2026 9:10 PM, Pablo Neira Ayuso wrote:
> > Hi,
> >
> > On Tue, Nov 10, 2026 at 08:29:39PM +0800, JiangJieHua wrote:
> >> Commit f19590b07cb6 ("audit: add audit_log_nf_skb helper function") an=
d
> >> commit 15b0c43aa621 ("audit: include source and destination ports to
> >> NETFILTER_PKT") introduced audit_log_nf_skb() and its transport header
> >> parsing.
> >
> > I guess conntrack is not enough in your scenario. How does your
> > ruleset look like?
> >
>
> The main scenario is conntrack not being enabled. The ruleset is:
>
>      Bridge table: nat
>      Bridge chain: PREROUTING, entries: 1, policy: ACCEPT
>      -j AUDIT
>
>      table inet filter {
>              chain output {
>                   type filter hook output priority filter; policy accept;
>                   log level audit
>              }
>      }
>
> Even with conntrack enabled, two cases are still affected:
> - The bridge nat PREROUTING hook runs at priority -300, before conntrack
>     at -200.AUDIT sees the packet before conntrack has validated,
> trimmed, or defragged it.
> - Normal IPv6 packets with extension headers. ip6_rcv_core() sets
> transport_header to the first extension header, and conntrack does not
> update it. This makes skb_transport_offset() incorrect, so we read ports
> from the wrong location.
>
> > More comments below.
> >
> >> The helper returned early with -ENOMEM when skb_header_pointer() faile=
d for
> >> the network header, and the later port parsing did the same for the
> >> transport header.  Such an early return skips the remaining fields, so=
 the
> >> NETFILTER_PKT record is emitted with only "mark=3D" and without the ad=
dress
> >> and protocol fields.
> >>
> >> Log the address and protocol once the network header is available, and
> >> route the error paths through placeholder logging: a missing network h=
eader
> >> logs "saddr=3D? daddr=3D? proto=3D-1", as the pre-refactoring callers =
did, and a
> >> transport header that cannot be read where one is expected logs
> >> "sport=3D? dport=3D?".  The same "proto=3D-1" placeholder is used for =
an
> >> unknown bridge ethertype and an unknown nfproto, which previously prin=
ted
> >> "proto=3D?".
> >>
> >> Validate the IP version and the IPv4 header length, since bridge packe=
ts
> >> can reach the audit hook without the receive path validating them.  Lo=
cate
> >> the transport header from the network header instead of relying on
> >> skb_transport_offset(), which is not guaranteed to point at the transp=
ort
> >> header.  For IPv4, a non-first fragment or an unreadable transport hea=
der
> >> logs unknown ports; protocols without ports are unaffected.  For IPv6,=
 a
> >> non-first fragment leaves proto at IPPROTO_FRAGMENT (44) and a negativ=
e
> >> offset from ipv6_skip_exthdr() means the extension header chain cannot=
 be
> >> parsed; in both cases the transport header is not available, so keep t=
he
> >> addresses and protocol and do not log ports.
> >>
> >> Both callers ignore the return value (net/netfilter/nft_log.c and
> >> net/netfilter/xt_AUDIT.c), so make the helper return void instead of
> >> inventing error codes for a value nobody consumes.
> >>
> >> A packet whose network header cannot be read now logs:
> >>
> >>   before: mark=3D0x0
> >>   after:  mark=3D0x0 saddr=3D? daddr=3D? proto=3D-1
> > [...]
> >> diff --git a/kernel/audit.c b/kernel/audit.c
> >> index 631d6d4a23cf..c5997077a46b 100644
> >> --- a/kernel/audit.c
> >> +++ b/kernel/audit.c
> >> @@ -2511,8 +2511,8 @@ void audit_log_path_denied(int type, const char =
*operation)
> >>      audit_log_end(ab);
> >>  }
> >>
> >> -int audit_log_nf_skb(struct audit_buffer *ab,
> >> -                 const struct sk_buff *skb, u8 nfproto)
> >> +void audit_log_nf_skb(struct audit_buffer *ab,
> >> +                  const struct sk_buff *skb, u8 nfproto)
> >>  {
> >>      /* find the IP protocol in the case of NFPROTO_BRIDGE */
> >>      if (nfproto =3D=3D NFPROTO_BRIDGE) {
> >> @@ -2532,24 +2532,32 @@ int audit_log_nf_skb(struct audit_buffer *ab,
> >>      case NFPROTO_IPV4: {
> >>              struct iphdr iph;
> >>              const struct iphdr *ih;
> >> +            int thoff;
> >> +            bool frag;
> >>
> >>              ih =3D skb_header_pointer(skb, skb_network_offset(skb),
> >>                                      sizeof(iph), &iph);
> >>              if (!ih)
> >> -                    return -ENOMEM;
> >> +                    goto unknown_proto;
> >> +            if (ih->version !=3D 4 || ih->ihl < 5)
> >> +                    goto unknown_proto;
> >> +
> >> +            thoff =3D skb_network_offset(skb) + ih->ihl * 4;
> >> +            frag =3D ntohs(ih->frag_off) & IP_OFFSET;
> >
> > Are we going to add all these validations everywhere in the code?
> >
> > So we will have to validate that the IPv4 header is well-formed over
> > and over again?
>
> The version/ihl checks were added to handle malformed headers seen by
> bridge hooks. Should we drop these checks, or move the validation into a
> common helper as Florian suggested?

From an audit perspective it would be nice if we could simply call a
network helper that would let us know if the packet is properly formed
or garbage.  I would think the netdev folks would prefer that as well,
but one never knows.  You haven't gotten any definitive feedback on
this, so you might consider putting together a small RFC patch with
some suitable helpers and sending it to netdev/netfilter-devel (please
CC me too) to see if there is any interest.

> For normal packets, I think we should keep the fixes for non-first
> fragments and transport offset calculation, since those are unrelated to
> malformed headers.

I imagine that you could make a helper to report if the skb is
fragmented.  It could return a simple boolean flag and I think it
should only be a single line ... ?

--=20
paul-moore.com
