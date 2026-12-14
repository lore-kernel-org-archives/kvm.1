Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230910;
	b=psYspFK+AYFTzV7rpXvTVG6S7uk4k6REtkIsky69FvCwbznWDoX/zM8XJB4TepLL1E7c
	 f8gt1VZP+zsF4clZ8Gm5BTmpTlo4/yF8xry+hGb68q17o5i4h83W066Bd46N3R3rf21Iv
	 Bz4opaLPMvNUq63jofPNQSdCl8IcX3WGP7P3QfX3FqKfPya0BnMbVuUr96u2EMyrWfQ09
	 U3Zrl/FNjWk5X+dcSs3M875OVnbGLu2w/hYoi+hrhrxqhb/ynuQrMe/Ugvih2rteBMrNW
	 k7hUvAQDuZ5/EJOdPWiYeSYnhgu9qJo+VfUZ4lyL0RdO/ziSz89iLWtoJqaaWfx4Tmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230910;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=djvflAOkmjkFBhD/EGCHPfI8QBz//zYqMt2bLHKb5eU=;
	b=ZpAh3iXQ4dgEGVXSPx1+9bMJe4loYMUyrl+eYm2PF/2iPJ7DTRz6DjP+efM8y49NbE0N
	 8oM2rcZn9vpyWnhwYvhxv9mQWMFclzuko3rwlhwZf7ODUrwtCSwbL7zSaHWAP7Y5VJz7G
	 LBZ7lL76wNnkwCwDV/DbfhaOpl3+LMIcQmc3r2E9pW8N8K9W+EiwL3s3JErvHmFZJxLOv
	 Wt/gpJ5zbak/ego5clzTtwfzoXiDqUVjmyu83W3CxLy51nfeYsmm9hqKZ/1tKjcyRUMhN
	 cxLd4woKI4kqcMJ0ayj0+W8ZhxTenkCCK78dRS07+47IDPFdgFWWY2EkSD2g1vHnmfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C3UOAU9t;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cWve48fP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC679606A330
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 06:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC679606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C3UOAU9t;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cWve48fP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797230909;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=djvflAOkmjkFBhD/EGCHPfI8QBz//zYqMt2bLHKb5eU=;
	b=C3UOAU9tGzrRmpm5HTCAXhOpL+yyfSvRsQLx8wYe17TGgnF1/8EkDj8Qk14bLoZtWeko5t
	gGL5T74AquPzXmcpL64Tf/f+UEW9/NTyRS2nXAmcDiQ3XL/4eGLcYzmY0Qx9SVXrtZPS4u
	9ld3HPiI/zXfrzEYpm9+ITBdLYHJGBA=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-394-1Ne8VfqYMqaI6Y9f_HKtQw-1; Mon, 14 Dec 2026 06:48:26 +0000
X-MC-Unique: 1Ne8VfqYMqaI6Y9f_HKtQw-1
X-Mimecast-MFC-AGG-ID: 1Ne8VfqYMqaI6Y9f_HKtQw_1797230905
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f400b34631so40020145ad.2
        for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 22:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797230905; x=1797835705; darn=vger.kernel.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=djvflAOkmjkFBhD/EGCHPfI8QBz//zYqMt2bLHKb5eU=;
        b=cWve48fP85cMEtXUhe0MutJULlgCFjddoXfdozwzGm2zqJ/nfDYcnyPv3dJa8ovN20
         DlOBVhWtit40RFI+SH40QcSNboIakP2Yr8ts9hRzVxOG3+1CNfHI8410TvAisFP7Ti/d
         hqOhc8FeuvX0/mgcnIeNZyXwLTDZtNgyHZ9tLhPwHCSREwjMpbqWPgoSARGxgDjbX4cf
         Fg0eSUdRf4XAqRWSjvPW+qX+U1OfiUY2gBB3/9spw0y12W7Sx3z2R9NqcXi+2cqTUL6V
         Swx/ZjPZnLda250BoPnx4B3ti5i9DHYUnFIL1dU16vbNXq3W7UBMlHo/evoipw1dl5hr
         83ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797230905; x=1797835705;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=djvflAOkmjkFBhD/EGCHPfI8QBz//zYqMt2bLHKb5eU=;
        b=IO5ZilCAk8ICxWllTxo9/8I1RAS0GcMNPDdKp1/BB7/l7ST7lYnTCABvcsnQaZNiEA
         WnOaqxiso1JibED+2k0ZLF+geCJ5OExJmrvzRhl8ycZOYNZzI18iTiLqh7AxYhy4n2IS
         vMfucwAacFqCBpMRCzN67z37OdTTM0yiYxB6RGo24S2dza8ii1n818xfHBO26t9PklSO
         83qqxp+YfTgerHAFhzt0GVqgbAQxG8OwjXr8qAGqr52d0oJ7o0CkvA4/S+p8jxFQwi+y
         kj4RqZRaspaIJnEPDdI6JTagXB4cv84RRMJ3iHweBrnmH6sydOem2ALNrp4hDLQBFI/w
         U3YQ==
X-Forwarded-Encrypted: i=1; AL+hErHVCAcFtBdxLnPV8vwke/s6rFK0hMoP0aRSKVonuMimqxP2DKdoLsIXx3frg2hxxkSTRYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCvl8EJqIyfj/onUnx2Ju+tez0zClweNXEoQrhDafM3FP8wQGU
	0dS3ME4f5vFm9OP2eufumz8VF/IbBNzMPG/CSZX6RAF4dTn4tbRCO7Q3yNlB84GEfHwX96JFHg6
	Wm9EV8rgkYu+7dn51+zGcc//0WH0Xrju4LUF3fxVoKnmanUO85FaZlg==
X-Gm-Gg: AZFdTZdtSrJh/oUwISzw3wqEauGxdny5IMU9XMoL3yCMzPm8P74YmBnxHBPt5mh/OV4
	qb3Ip2EtHkGn7CTHwMtaOXG7Dws18op7d6hYObXlkil/AnWZmLRZbKZABiFNaSaW4laU3QAKiZc
	rdua/Ymw/bp/OOBdsueZQUjey6LfyCK0Onr8PbQf53H3Krg+TbeMHhbZYMhQgeHzw8f+GXLoku/
	yge8LXFqvkUuq+VPU3LreKLZtwIMWmDoU39fZlAsrIMJIfBXiG8+YyJyhKWumM9UZZMAe/Uul+v
	7JQqpJSirDn41b4TgVsI6fP0Hp/x5ZqlZqyFJVwIIgBYjvn8hGtwfKyip3iO0F/l8c1GDDNrtQl
	anCY/4Y7bzEDhVgaWxbtKBYyq4+4EUlEHrgYf79nys4eYiVH9PSk6/Mga7UEpw7yPIrcqGvDS0F
	weN9bqhTnNlEDI1xHurQ==
X-Received: by 2002:a17:903:3885:b0:2ed:130f:869d with SMTP id d9443c01a7336-2f4a973bd4emr44164725ad.43.1797230905239;
        Sun, 13 Dec 2026 22:48:25 -0800 (PST)
X-Received: by 2002:a17:903:3885:b0:2ed:130f:869d with SMTP id d9443c01a7336-2f4a973bd4emr44164605ad.43.1797230904689;
        Sun, 13 Dec 2026 22:48:24 -0800 (PST)
Received: from fc40 ([106.219.132.68])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f4b2d6137esm33525435ad.1.2026.12.13.22.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:48:24 -0800 (PST)
Date: Mon, 14 Dec 2026 12:18:18 +0530 (IST)
From: Ani Sinha <anisinha@redhat.com>
To: Michael Roth <michael.roth@amd.com>
cc: qemu-devel <qemu-devel@nongnu.org>, qemu-stable@nongnu.org, 
    Paolo Bonzini <pbonzini@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
    Zhao Liu <zhao1.liu@intel.com>, kvm@vger.kernel.org
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across confidential
 reset
In-Reply-To: <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
Message-ID: <b6bc16ba-efff-354f-544b-3b5df9cbc0a3@redhat.com>
References: <20261208184129.24960-2-michael.roth@amd.com> <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com> <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf> <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
 <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="279738495-1539021022-1797230904=:650578"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--279738495-1539021022-1797230904=:650578
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT



On Fri, 11 Dec 2026, Michael Roth wrote:

> On Fri, Dec 11, 2026 at 01:05:34PM +0530, Ani Sinha wrote:
> >
> >
> > > On 10 Dec 2026, at 11:29 AM, Michael Roth <michael.roth@amd.com> wrote:
> > >
> > > On Wed, Dec 09, 2026 at 04:52:32PM +0530, Ani Sinha wrote:
> > >> Hi Michael,
> > >
> > > Hi Ani,
> > >
> > >>
> > >>> On 9 Dec 2026, at 12:11 AM, Michael Roth <michael.roth@amd.com> wrote:
> > >>>
> > >>> Currently the reset vector for APs (non-boot vCPUs) is scanned for (in
> > >>> the OVMF firmware binary) in sev_es_save_reset_vector(), which saves the
> > >>> result in the AP's VMSA structure, along with the vCPU's reset-time
> > >>> register state. sev_es_set_reset_vector() will then later sync that
> > >>> VMSA state to the actual vCPU state prior to launching the guest. So the
> > >>> guest launches with the vCPUs in the expected reset state, and the
> > >>> measurement of that register state as recorded by the host will match
> > >>> the expected measurement based on the VMSA values.
> > >>>
> > >>> However, on confidential reset, the firmware will be reloaded and
> > >>> re-scanned for the reset vector via sev_es_save_reset_vector(), which
> > >>> will then be sync'd into the VMSA for the vCPU along with all the rest
> > >>> of the vCPU registers. However, the vCPU will not be in a reset state at
> > >>> this point, so stale register values from before the reset will be
> > >>> stored into the VMSA. Then when sev_es_set_reset_vector() is called
> > >>> later, these stale VMSA values will be synced back to the vCPU register
> > >>> state prior to re-launching the guest. This causes the measurement to
> > >>> potentially change after each reset, which is generally a fatal
> > >>> situation for the guest owner.
> > >>>
> > >>> Fix this by 1) no longer relying on the VMSA to store the reset vector
> > >>> and instead storing it in the sev-es-guest/sev-snp-guest object common
> > >>> state, and 2) always doing an explicit reset of the vCPU before
> > >>> initializing a fresh VMSA structure so that the VMSA will contain the
> > >>> reset-time vCPU state just like it did for the boot-time launch of the
> > >>> guest.
> > >>>
> > >>
> > >> I can see what you are trying to do. I am wondering how this works with IGVM with respect to the reset.
> > >> Recently I sent a patch there to fix cpu state not getting pushed into KVM
> > >>
> > >> https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg01611.html
> > >>
> > >> Do we need to do anything else here?
> > >
> > > It sounds like in your case you needed to defer all the way till the end
> > > of igvm_reset_hold() in order to load in the final VMSA state to the
> > > vCPU before syncing to KVM (via sev_apply_cpu_context(cpu)).
> > >
> > > I saw that IGVM was still calling the sev_apply_cpu_context() via
> > > sev_es_set_reset_vector(),
> >
> > With or without IGVM, I see this code path being called on SEV-SNP reset:
> >
> > pc_machine_reset() -> cpu_reset() -> device_cold_reset() -> x86_cpu_reset_hold() -> kvm_arch_reset_vcpu().
> >
> > With IGVM, this is called after igvm_reset_hold(). Given this ...
> >
> >
> > > but from the looks of it that is too soon for
> > > IGVM (in the reset case at least, not sure if it has any relevance at
> > > initial boot), and it'll just get re-written later.
> > >
> > > So your patch seems sufficient for IGVM, and as far as this patch...
> > >
> > >>
> > >>>
> > >>> diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
> > >>> index 411f28dde2..2ccda083eb 100644
> > >>> --- a/accel/kvm/kvm-all.c
> > >>> +++ b/accel/kvm/kvm-all.c
> > >>> @@ -2900,8 +2900,18 @@ static int kvm_reset_vmfd(MachineState *ms)
> > >>>     * for confidential guest, this is the last possible place where we
> > >>>     * can call synchronize_all_post_init() to sync all vcpu states to
> > >>>     * kvm.
> > >>> +     *
> > >>> +     * That also means this is the last chance to reset vCPUs prior to
> > >>> +     * relaunching the guest, so go ahead and do that here too since the
> > >>> +     * normal reset that happens later will be too late for confidential VMs.
> > >>>     */
> > >>>    if (ms->cgs) {
> > >>> +        CPUState *cpu;
> > >>> +
> > >>> +        CPU_FOREACH(cpu) {
> > >>> +            cpu_reset(cpu);
> > >>> +        }
> > >>> +
> > >>>        cpu_synchronize_all_post_init();
> > >>
> > >>
> > >> I think when IGVM is used, we do not need to do either cpu_reset() or cpu_synchronize_all_post_init() here.
> > >
> > > Yes, I think they can be gated behind !IGVM, with your patch to igvm_reset_hold
> > > callback being the actual fix for the IGVM case.
> >
> > Is explicitly calling cpu_reset() here still needed?
>
> The pc_machine_reset()-triggered reset happens, which leads to
> sev_es_set_reset_vector() being called, which calls
> sev_apply_cpu_context() to sync VMSA state back to the now-reset CPU
> prior to launch_finish/mark_guest_state_protected().
>
> However, nothing does cpu_synchronize_all_post_init() until after
> mark_guest_state_protected(), so the measurement change still occurs.
>

Ah I see.

> The existing cpu_synchronize_all_post_init() is documented to be "the
> last possible place where we can call synchronize_all_post_init()", so
> if we assume that's accurate then the reset would need to happen some
> time before that, which is why I added the explicit reset there.
>
> However, the other option is to add a later synchronization point that
> happens after the pc_machine_reset()-triggered reset, like your patch
> does for IGVM case (which makes the comment in kvm_reset_vmfd() seem a
> bit misleading).

Correct. That comment should have been updated by my other patch that you
tested to something like
“The last possible place where we can call synchronize_all_post_init()
EXCEPT if booted using igvm"

>
> 'reset_hold' phase doesn't seem to be the right spot to move it to in
> the SEV/non-IGVM case though, since there doesn't seem to be any
> guarantee of ordering vs. the actual CPU reset...
>

Agreed.

> >
> > >
> > > Though I wonder if it makes sense to implement an analogous
> > > sev_reset_hold to cover the scenario in this patch in a similar manner
> > > as you did.
> >
> > There is already sev_handle_reset() to handle the reset case. This callback is called on reset.exit() plaze so all state is locked in at this point.
>
> Yes, and that might be the better spot since we know it will happen
> after pc_machine_reset()-triggered CPU reset, and we know that's where
> mark_guest_state_protected() happens.
>
> This would even cover the IGVM case, but only for SEV...
>
> >
> > >
> > > I'm not sure who would still be relying on the
> > > cpu_synchronize_all_post_init() in kvm_reset_vmfd() at that point. TDX
> > > maybe?

No not TDX. I looked at this closely. That call
cpu_synchronize_all_post_init() at the end of kvm_reset_vmfd() call is
only for SEV-SNP. For TDX, it’s a NOOP because for TDX, kvm_init() does
kvm_mark_guest_state_protected(). Therefore, by the time this call is
made, the guest state is already protected. Thus
kvm_cpu_synchronize_post_init() just bails out without doing anything.

I guess it would just become the defacto sync point for anyone
> > > that doesn't implement a reset_hold callback.

I think any platform that needs it should implement a reset hold callback
going forward. There should not be a call to
cpu_synchronize_all_post_init() in platorm agnostic code.

> >
> > Since we are regenerating the state of the vm, from KVM perspective it’s a new VM. So that is why reset_vmfd() needs to call cpu_sync just like it does when a new VM is started.
>
> The IGVM sync, and the proposed movement of SEV/non-IGVM sync to 'exit'
> phase would make it a noop for those cases though. Not a big deal, but
> if we had something like a generic 'exit' phase callback for all CGS
> implementations it seems like that would cover all cases including for
> IGVM, with the existing sync at the end of qemu_system_reset() handling
> all the non-Coco/CGS cases (including for IGVM)...
>
> But there's no guarantee of that exit phase callback happening before
> e.g. sev_handle_reset() where the VMSA sync happens, so maybe cleaning
> up the code should be left as a separate follow-up...

Therefore, the clean solution is to do this that will most likely solve
your problem and mine

diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
index 411f28dde2..2afdb2207d 100644
--- a/accel/kvm/kvm-all.c
+++ b/accel/kvm/kvm-all.c
@@ -2896,14 +2896,6 @@ static int kvm_reset_vmfd(MachineState *ms)
      * kvm fd has changed. Commit the irq routes to KVM once more.
      */
     kvm_irqchip_commit_routes(s);
-    /*
-     * for confidential guest, this is the last possible place where we
-     * can call synchronize_all_post_init() to sync all vcpu states to
-     * kvm.
-     */
-    if (ms->cgs) {
-        cpu_synchronize_all_post_init();
-    }
     trace_kvm_reset_vmfd();
     return ret;
 }
diff --git a/target/i386/sev.c b/target/i386/sev.c
index aee771f692..77d63fed03 100644
--- a/target/i386/sev.c
+++ b/target/i386/sev.c
@@ -2083,6 +2083,15 @@ static void sev_handle_reset(Object *obj, ResetType type)
         return;
     }

+    /*
+     * when this function returns, the state of the vm including
+     * that of the vcpus are locked. Therefore, later when qemu_system_reset()
+     * is called, a call to cpu_synchronize_all_post_init() is skipped. Hence,
+     * this is the last opportunity to call cpu_synchronize_all_post_init() to
+     * sync vcpu state back into kvm. This call here covers both igvm and
+     * non-igvm vm initialization and reset cases.
+     */
+    cpu_synchronize_all_post_init();
     sev_add_kernel_loader_hashes(&sev_load_ctx, &error_fatal);
     if (sev_es_enabled() && !sev_snp_enabled()) {
         sev_launch_get_measure(NULL, NULL);

I have tested the above for TDX. It does not break guest init or reset.
I have also asked Gerd to test this for his test case with IGVM and check
if it still fixed the issue he reported to me. I think we will.

We should test that for TDX both with IGVM and without, the above patch
would fix everything and we can drop the patch I sent earlier. If it does,
it should simplify everything.

--279738495-1539021022-1797230904=:650578--
