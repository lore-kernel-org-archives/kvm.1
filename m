Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548461;
	b=C8kkvE+XQFbtb8uItJZ5yFvlYN/UoeeNFz0+eh32TkCIa8z+JBZlcoMGqTt4JqjparUj
	 KNr1gIepHXxV6hq+ETvd2wIgJMbSi+8t0nAGhSrciRGhSp2sm4nDnxboAR8AR24/JwCTe
	 f23+o1GiD0Qns7FyHC0dbiPk+btp9viI1QWGcL0MBDypV/1KiOhum7oGZI7bi0HJFKXZW
	 G/kvp5c7DUP9xLxi+UyiE5axFO2Hj9wyQf6z3LAgdO0lSW9PV7RWZ/WfTJO0c5aPwscHf
	 JNKarGE0dEXQ0g/Lo9gTUWkZNXG03hrNOQQ+LbbkDB3hR5DLILkpnWAS53bqtNHvvtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=w+2DxT9VXwippDHCTanD+D5Ri7ESIO8iPFpwMYj2rOA=;
	b=O9vGuJxC9LSfRJJgTsBRvFuYJUdph4S1TtJB1N+jZq1mVk308J6Q6VPrGb089epi0ifG
	 RzGq8QC6DGmT8zdgwV1+WqNtEHCZz3aDgOUtLS3DWKx6fL18UmLgYASz3G9+yDiEw34MN
	 o3NFL/DO4PJkzUeg/ZtHdTHFEY8ORDDcfgXnkLy/ZYe2YTKLYVqTV867JduwrKcvPN1ok
	 W9V6qidTw0oJE8/M/+J9Hxli+QK0xnES8i+xZEzyHyiJRLwpQ/LxgcChwt2eYSdYXK53X
	 vimKTYOsuCTTsphx0KzM/GV9hgViaOIVXYnNXdjhgEHbXuBKstzDW4YlXqrt4+RN5qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Se2dVvHz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13484606A31F
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 12:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13484606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Se2dVvHz
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b9694f4fa1so15924917b3.2
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 04:47:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548459; cv=none;
        d=google.com; s=arc-20260327;
        b=RFj1FDTSBwNl7mQh/9KN8PSClABlnrFC6kuBu+mATQzN7Uc9BRkfMVJTBAQNoG1Th/
         xG1IF3rNI/UGxrRjBQPih7XmOQbue48U7S3bzSC1JPdmtDu45AWsCEP7q0iBvlsuatGQ
         3+g4BhX74YD/c1xE7FxBGNhv7i7ouQwInezeDmyNt8m3QjPEdP9NfEfS6NFbGVZQLC7E
         mVSAf4zRmOnAvpGWwOcH//D54xWskx+HdwRIiNQXCQtz6urpQnwfEmBrpX7Gwk+hElQ3
         +2rDrrg0zQL3rw2nBoJMzldah9opG6NPeSTVHqMP91QkJAnKtwZdwKE8j/TYuIjZBhV/
         293g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w+2DxT9VXwippDHCTanD+D5Ri7ESIO8iPFpwMYj2rOA=;
        fh=Jhss184danaRC9q6LWlg5jvknq2uzbbyIs9/Giz4MGk=;
        b=eQc8wZYO8Pgg9SQzGMruhLYTrzn3P8PIEEuF3OX3+9Q0melrn70fgi0mpgMYDF6UFW
         A2ZaWMTOPYVP49EIJQer21S9EBRYPnmeKFSTAKnrnXwKkkbSVsmTI4vtb4SYbK9/uzLU
         bI7NJ8dHxN7uVKn9/cFvIyWiktNx9X6qhrJCK71TS6jckAWF+ZFoETgGQ2xMHVrWwzfr
         8t3dvIPvVd5qVm4lGdfp7V/QduHfTJqdMrXf9JAm8py+lnTwpKGCXb2T0aVLpixN2/zn
         FqDn2fTXNnQRCe0J+D898Bb98UVrWvrdKt8ay37Z9WoiMJ5OjK09LdTG0kxIV4u7KdTp
         S03Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548459; x=1799153259; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w+2DxT9VXwippDHCTanD+D5Ri7ESIO8iPFpwMYj2rOA=;
        b=Se2dVvHzYNho/ivXHsxkYzJ5TnegFFlrcjdiuAwZ5okXoKL97Cr0dkcW6Hz3xqnP2l
         x74ow4CtmNRaBeFQs8Hv+v4T/VFXMHjR0visljFlhcU2G84VJiBi/v88pOa1/hSqWRmL
         91+8fR1Jyxh7TA7//rg3zU8XUZyt9jZx0G0hvk92c5y/9fNzfdKp3rPE387LgACEfuSB
         2u3e/c9+ZdM5B9RvDCMkbEmKm/Miq961hPD1jIaRar/HAagfkNl2p6FVxPT6w3FXitMG
         h6/fv9WTDbw0HBl6NNq5u7guVTsQXdkgpdHfxBvfGdHGBIuVm7gncgjnGTI7UdcS25KK
         gDeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548459; x=1799153259;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w+2DxT9VXwippDHCTanD+D5Ri7ESIO8iPFpwMYj2rOA=;
        b=HOjBVcWjIUBSVKHY6r7j5EQeBhaARbULpDWnKLUh8nLoIeL4JLY9q6O7mrzlW8qYv4
         mi48azCf93TG9EpVrXHcQXebUImnl4NlpW1j9PMjJ8YYXOsPDq+C68QZugzTUVGsuhHI
         yttsRCNA2hE7Et4mkPnVQCttDtIEOrM9LUO2fluZvywg522odrBfD6h4GGuYsz2ZbPjp
         xHDCBe/pcfjO1MP81Vn8hMuCBUP6a8OZOb977qMeMzhwDSZiQYQIHtDC3zsHgs9S2hpK
         ee9yBaTDKElgPftEPQRNY616Kvx1a1fwJW22NQ6VZzCPwq8e/VyzrV5fyY4WLL5d4vHO
         PBIQ==
X-Gm-Message-State: AB4q+uFsvUXpK0VZp08nANxYaXMT/V5HG3Ixhzk1fKDuC94PfMWUKl7i
	gegP4vbgBjva9B6MlgzXLhN3VbY30UKmWZMJ/XI8QSVoJ3fxgX2p1VO1MrGmtdfAm9LaDjoiPQN
	d4fAfJ4bPUC1nADZ38lCkm+IgUj9SyHQ=
X-Gm-Gg: AZFdTZfNIAPA7d4clT6x3Iq50rFkNwqReiQvMNH8lyh/HmDqG0BVVF1k+RPuh6VL3CB
	smCK8XmUQ9hpXnfQ+h+tTyybc7poaxPkixxLQ8zlVjNrxTS/MOfCfSuHtAarJW9r4pQtDM1XuFD
	DqtAzYFqEgO3suD8GpsODDFOdtku6iRA+TYV32LhTJLCKwPUexFK2Q74pb7DLXdxgMGkuGSxkKM
	98Uv5GeGQ4jzWFtZLpDXg39fwrWHI6FHuRLJ1Xw8O91fNgHKFeaBxOX5ziblqr+K4UHz/FJf1m4
	ZbLnQoeJENIzWFup7NlR7OiSAUdzeJtwovOF2D53GLNYw76iGthFIM7cONTkp83yoySDCYso2DN
	xRYTMM60cIjQKLbwdQOVpY/TIDTUPzwRlF7AuNWpb/xwG9xiOa3ep9gy3UEKqECe+M/VJqYlQPp
	YCyKgtQzgeLwhaB1vBHGgUuXif/PCzclSCdD78EK3uoA==
X-Received: by 2002:a05:690e:134f:b0:682:326d:6acb with SMTP id
 956f58d0204a3-682326d7412mr3464888d50.41.1798548458461; Tue, 29 Dec 2026
 04:47:38 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224104541.2811846-1-holyting07@gmail.com>
 <sashiko-outbox-287211@kernel.org> <kupy099i984.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
In-Reply-To: <kupy099i984.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
From: =?UTF-8?B?7J206rK97J6s?= <holyting07@gmail.com>
Date: Tue, 29 Dec 2026 21:47:26 +0900
X-Gm-Features: Aa3M54poJiHiWkzRImoEvbWopkfSg6PBUJGm7NIh44XupLe0l0XSpgTkDtbUKgE
Message-ID: <CAMB6_ZiFWVTvzZ9m7e7JDR=oH1Xn7z03oSWNyy7uwK8b_YVZEg@mail.gmail.com>
Subject: Re: [PATCH] KVM: x86: Don't write SynIC messages into SMRAM
To: Vitaly Kuznetsov <vkuznets@redhat.com>
Cc: kvm@vger.kernel.org, sashiko-reviews@lists.linux.dev, seanjc@google.com, 
	pbonzini@redhat.com
Content-Type: multipart/mixed; boundary="000000000000fabc490663c5312b"

--000000000000fabc490663c5312b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 2026/12/29 2:52, Vitaly Kuznetsov wrote:
> I can't say how big of a problem the contention is but I guess we can
> use cached access instead (like how we do async PF or VP assist). Very
> lightly tested (and, obviously, AI-generated) patch attached.

Thanks, Vitaly. Your patch fixes the SMRAM write. I found one issue: it
ignores the return value of kvm_gfn_to_hva_cache_init().

If SIMP points to a page without a memslot, the cache keeps its old GPA
and length. With no previous SIMP setting, the next delivery hits the
WARN_ON_ONCE() in kvm_is_guest_access_ok(), so a guest can trigger it. If
a page was already cached, delivery can write to the old page after a
memslot update.

The attached diff moves cache initialization into synic_deliver_msg(),
like record_steal_time(). Feel free to squash it. My tests with the
combined patch passed on Intel, on AMD under QEMU TCG, and with OVMF. The
diff and tests were AI-assisted.

Please include these trailers in the final patch:

Fixes: 1f4b34f825e8 ("kvm/x86: Hyper-V SynIC timers")
Cc: stable@vger.kernel.org
Reported-by: Kyungjae Lee <holyting07@gmail.com>
Tested-by: Kyungjae Lee <holyting07@gmail.com>

Thanks,
Kyungjae

2026=EB=85=84 12=EC=9B=94 29=EC=9D=BC (=ED=99=94) =EC=98=A4=EC=A0=84 2:52, =
Vitaly Kuznetsov <vkuznets@redhat.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1=
:
>
> sashiko-bot@kernel.org writes:
>
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] KVM: x86: VM-wide last_used_slot contention in
> >   synic_deliver_msg()
> > --
> >
> > commit 8d30636f04918a2f137154370bd0651c291bc922
> > Author: Kyungjae Lee <holyting07@gmail.com>
> >
> > KVM: x86: Don't write SynIC messages into SMRAM
> >
> > This commit changes synic_deliver_msg() to access the SynIC message pag=
e with
> > kvm_read_guest_page() and kvm_write_guest_page() instead of the vCPU-sc=
oped
> > variants so messages go to the default address space rather than SMRAM =
when a
> > timer expires in SMM.
> >
> >> diff --git a/arch/x86/kvm/hyperv.c b/arch/x86/kvm/hyperv.c
> >> index eaa44b68dcc58..b4e7d497db32d 100644
> >> --- a/arch/x86/kvm/hyperv.c
> >> +++ b/arch/x86/kvm/hyperv.c
> >
> > [ ... ]
> >
> >> @@ -790,11 +790,15 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_=
synic *synic, u32 sint,
> >>       * .msg_pending before checking .message_type.  However, this fun=
ction
> >>       * is only called in vcpu context so the entire update is atomic =
from
> >>       * guest POV and thus the exact order here doesn't matter.
> >> +     *
> >> +     * The message page belongs to the OS.  Don't use the vCPU's curr=
ent
> >> +     * address space, the timer may expire while the vCPU is in SMM a=
nd
> >> +     * the message must not end up in SMRAM.
> >>       */
> >> -    r =3D kvm_vcpu_read_guest_page(vcpu, msg_page_gfn, &hv_hdr.messag=
e_type,
> >> -                                 msg_off + offsetof(struct hv_message=
,
> >> -                                                    header.message_ty=
pe),
> >> -                                 sizeof(hv_hdr.message_type));
> >> +    r =3D kvm_read_guest_page(kvm, msg_page_gfn, &hv_hdr.message_type=
,
> >> +                            msg_off + offsetof(struct hv_message,
> >> +                                               header.message_type),
> >> +                            sizeof(hv_hdr.message_type));
> >>      if (r < 0)
> >>              return r;
> >>
> >> @@ -805,20 +809,20 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_=
synic *synic, u32 sint,
> >>              hv_hdr.message_flags.asu8 =3D 0;
> >>              hv_hdr.message_flags.msg_pending =3D 1;
> >>
> >> -            r =3D kvm_vcpu_write_guest_page(vcpu, msg_page_gfn,
> >> -                                          &hv_hdr.message_flags,
> >> -                                          msg_off +
> >> -                                          offsetof(struct hv_message,
> >> -                                                   header.message_fla=
gs),
> >> -                                          sizeof(hv_hdr.message_flags=
));
> >> +            r =3D kvm_write_guest_page(kvm, msg_page_gfn,
> >> +                                     &hv_hdr.message_flags,
> >> +                                     msg_off +
> >> +                                     offsetof(struct hv_message,
> >> +                                              header.message_flags),
> >> +                                     sizeof(hv_hdr.message_flags));
> >>              if (r < 0)
> >>                      return r;
> >>              return -EAGAIN;
> >>      }
> >>
> >> -    r =3D kvm_vcpu_write_guest_page(vcpu, msg_page_gfn, src_msg, msg_=
off,
> >> -                                  sizeof(src_msg->header) +
> >> -                                  src_msg->header.payload_size);
> >> +    r =3D kvm_write_guest_page(kvm, msg_page_gfn, src_msg, msg_off,
> >> +                             sizeof(src_msg->header) +
> >> +                             src_msg->header.payload_size);
> >
> > [Severity: Medium]
> > Does switching to kvm_read_guest_page() and kvm_write_guest_page() intr=
oduce
> > VM-wide cacheline contention on slots->last_used_slot?
> >
> > Previously, kvm_vcpu_{read,write}_guest_page() used kvm_vcpu_gfn_to_mem=
slot(),
> > which caches in vcpu->last_used_slot and avoids mutating the VM-wide
> > slots->last_used_slot.  The VM-wide helpers call gfn_to_memslot() twice=
 per
> > message, writing slots->last_used_slot on every miss.
> >
> > In multi-vCPU guests using message-mode Hyper-V synthetic timers whose =
SynIC
> > message pages span multiple RAM memslots, this bounces the struct kvm_m=
emslots
> > cacheline shared with slots->generation and slots->gfn_tree across CPUs=
,
> > degrading concurrent memslot lookups on all vCPUs.
> >
> > Using a per-vCPU gfn_to_hva_cache (as record_steal_time() and
> > apf_put_user_notpresent() do), or looking up address space 0 via
> > search_memslots() without updating slots->last_used_slot, would avoid S=
MRAM
> > without causing this contention.
>
> I can't say how big of a problem the contention is but I guess we can
> use cached access instead (like how we do async PF or VP assist). Very
> lightly tested (and, obviously, AI-generated) patch attached.
>
> --
> Vitaly
>

--000000000000fabc490663c5312b
Content-Type: text/plain; charset="US-ASCII"; name="on-top-of-your-patch.txt"
Content-Disposition: attachment; filename="on-top-of-your-patch.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_my8p9x0q0>
X-Attachment-Id: f_my8p9x0q0

LS0tIGEvYXJjaC94ODYva3ZtL2h5cGVydi5jCisrKyBiL2FyY2gveDg2L2t2bS9oeXBlcnYuYwpA
QCAtMzA4LDEwICszMDgsNiBAQCBzdGF0aWMgaW50IHN5bmljX3NldF9tc3Ioc3RydWN0IGt2bV92
Y3B1CiAJCQkJYnJlYWs7CiAJCQl9CiAJCXN5bmljLT5tc2dfcGFnZSA9IGRhdGE7Ci0JCS8qIE5v
dGU6IGt2bV9nZm5fdG9faHZhX2NhY2hlX2luaXQoKSBhbHdheXMgdXNlcyBub24tU01NIGFkZHJl
c3Mgc3BhY2UgKi8KLQkJaWYgKGRhdGEgJiBIVl9TWU5JQ19TSU1QX0VOQUJMRSkKLQkJCWt2bV9n
Zm5fdG9faHZhX2NhY2hlX2luaXQodmNwdS0+a3ZtLCAmc3luaWMtPm1zZ19wYWdlX2hjLAotCQkJ
CQkJICBkYXRhICYgUEFHRV9NQVNLLCBQQUdFX1NJWkUpOwogCQlpZiAoIWhvc3QpCiAJCQlzeW5p
Y19leGl0KHN5bmljLCBtc3IpOwogCQlicmVhazsKQEAgLTc4MSwxMiArNzc3LDIwIEBAIHN0YXRp
YyBpbnQgc3luaWNfZGVsaXZlcl9tc2coc3RydWN0IGt2bV8KIAlzdHJ1Y3Qga3ZtX3ZjcHUgKnZj
cHUgPSBodl9zeW5pY190b192Y3B1KHN5bmljKTsKIAlzdHJ1Y3QgZ2ZuX3RvX2h2YV9jYWNoZSAq
bXNnX3BhZ2VfaGMgPSAmc3luaWMtPm1zZ19wYWdlX2hjOwogCWludCBtc2dfb2ZmID0gb2Zmc2V0
b2Yoc3RydWN0IGh2X21lc3NhZ2VfcGFnZSwgc2ludF9tZXNzYWdlW3NpbnRdKTsKKwlncGFfdCBt
c2dfcGFnZV9ncGEgPSBzeW5pYy0+bXNnX3BhZ2UgJiBQQUdFX01BU0s7CiAJc3RydWN0IGh2X21l
c3NhZ2VfaGVhZGVyIGh2X2hkcjsKIAlpbnQgcjsKIAogCWlmICghKHN5bmljLT5tc2dfcGFnZSAm
IEhWX1NZTklDX1NJTVBfRU5BQkxFKSkKIAkJcmV0dXJuIC1FTk9FTlQ7CiAKKwkvKiBOb3RlOiBr
dm1fZ2ZuX3RvX2h2YV9jYWNoZV9pbml0KCkgYWx3YXlzIHVzZXMgbm9uLVNNTSBhZGRyZXNzIHNw
YWNlICovCisJaWYgKChtc2dfcGFnZV9oYy0+Z3BhICE9IG1zZ19wYWdlX2dwYSB8fCAhbXNnX3Bh
Z2VfaGMtPmxlbiB8fAorCSAgICAga3ZtX2lzX2Vycm9yX2h2YShtc2dfcGFnZV9oYy0+aHZhKSkg
JiYKKwkgICAga3ZtX2dmbl90b19odmFfY2FjaGVfaW5pdCh2Y3B1LT5rdm0sIG1zZ19wYWdlX2hj
LCBtc2dfcGFnZV9ncGEsCisJCQkJICAgICAgUEFHRV9TSVpFKSkKKwkJcmV0dXJuIC1FRkFVTFQ7
CisKIAkvKgogCSAqIFN0cmljdGx5IGZvbGxvd2luZyB0aGUgc3BlYy1tYW5kYXRlZCBvcmRlcmlu
ZyB3b3VsZCBhc3N1bWUgc2V0dGluZwogCSAqIC5tc2dfcGVuZGluZyBiZWZvcmUgY2hlY2tpbmcg
Lm1lc3NhZ2VfdHlwZS4gIEhvd2V2ZXIsIHRoaXMgZnVuY3Rpb24K
--000000000000fabc490663c5312b--
