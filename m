Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196977;
	b=1WpVG1xSb7u2VwsSODLIRdaLH+fvN6gLOkIb0XdfYEyUfNKCJrlCJpIwYpgC5zutKTtI
	 MNNT0B/hdbKnG3jOlnmnZx4QJV+9V5uL1xLX08e0iUf9M91o2fpw3RhWPfKh4M6QYLeEz
	 OVvhq7dn4QgEqpA6Qh+EYFek7g1cQT0a0JF22agj8wmOc4MFeBm1+BYuIssvfi2JYB1Rr
	 icvgDuQLYNuIbvcKPtnnRd5LE9ani66BxBlNQeMy+JG8sUyVcrjBaj+oHAUZMpdccZqSr
	 +NDXXPHSZaY/uA+D3k9BDPP7BU8R8t8V/HGpgxS1GIIlgdUUyKUdBCeb4nAa9SqaOZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196977;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=dbrxkJ3nq7mYTPNUl6DwDnjPyeG+4skgIwIXHKPYfZ4=;
	b=fZva+UPIGZnoNKrFdFwJvETy197DFcFlaK17oCWjb/7kPC0AxuYFnfBjmeyNKd3oTgXC
	 5jYmu6si1IYIzECnJyYf3j+LU95GWXKgUqH0yt9GXf2TjVClqd7xjw0gQul+EFt4z/WIA
	 ebUm59CEMS0sNNRAg13UcT+XocsF2BaQCfyzioVSpOqVyZ8xwtsixk8iLv7tl4PDjf4Pj
	 vM90cTGbobFJVoDltk5QatYFtIGP1tQrFMNFWiynOA5W/PvkvIuXD5bbFXgza9D2K1hxj
	 /z5VXrRgisIaYreeQOBVX3fEvQrSjebBSBjPKkfhMOblTehX8pxVkh+jETIgTKcvfxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b="MHb/jI0G";
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C6E606A682;
	Fri, 25 Dec 2026 11:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33C6E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=MHb/jI0G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=dbrxkJ3nq7mYTPNUl6DwDnjPyeG+4skgIwIXHKPYfZ4=; b=MHb/jI0GMUY5KD8Anx/M765olU
	zzuhBEg/NVPkJZR+hCv5EKh4T+NQ38RWLb5L9iAMfoHgyzZ+AE9VKOoG17zkjlSLhOvrVvzuB6YBw
	UkFtDSDQCJFDwS6hePQD9GNzPpG2f6OMpJBVbNw4R7zVwXx1i3OZFIeULnsxK17bGjl+INKnirSLm
	dIf1xjFmPWvW2XgE82K82Rlj8OaTqZrHOJOF9kROgv4pPCcytMIIwCcBSqK2VjCjwp7dWGl1qifgr
	2MG99iJE5ynCDagGewUrP7ycIXYaarvtPl4yoMSmAg80OYLkhZJ36y1rfBB5lEKPyH6379jrpFjD6
	P67nxXKQ==;
Received: from mailer.gwdg.de ([134.76.10.26]:33935)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3B1-009bUD-1E;
	Fri, 25 Dec 2026 12:09:35 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3B1-000000001PS-1QI3;
	Fri, 25 Dec 2026 12:09:35 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 25 Dec
 2026 12:09:34 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>
CC: <amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>,
	<pbonzini@redhat.com>, <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, <hpa@zytor.com>
Subject: Re: [PATCH] KVM: SEV: Don't trip the kvm->lock assertion if VM creation fails
Date: Fri, 25 Dec 2026 12:09:21 +0100
Message-ID: <20261225110921.4097463-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ayrtVxVdEcRNoHWx@seanjc-mac.roam.internal>
References: <ayrtVxVdEcRNoHWx@seanjc-mac.roam.internal>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MBX19-GWD-06.um.gwdg.de (10.108.142.59) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

On Tue, Dec 22, 2026, Sean Christopherson wrote:
> Well that's just silly.  I can't think of any reason why the refcount needs to
> be initialized prior to calling into arch code.  Handing out references at that
> stage *can't* be safe, as the VM is still not ready.  KVM needs to initialize
> the refcount before adding the VM to vm_list, but AFAICT that's it.

Agreed, that's the better place to fix it.  And please ignore the second
copy of my patch from December 25, I resent the old version by mistake.
Sorry for the noise.

I tested your diff with PROVE_LOCKING on kvm-x86/next 692aec42b449, in a
VM on a Zen 4 box.  Without it, the splat shows up in 3 out of 3 runs, with
it in none, and KVM_CREATE_VM still fails with -EINTR as it should.

There's one user in arch code, though, which Sashiko pointed out in its
reply to the resend: s390 sets a memslot in kvm_arch_init_vm() for
KVM_VM_S390_UCONTROL.  Since 83e8d26455db ("KVM: Disallow setting memslots
when the VM is being destroyed"), kvm_set_memory_region() WARNs and returns
-EIO if users_count is 0, and the KVM_BUG_ON() around the call then kills
the VM.  I only read the code for that one, I don't have an s390 to try it
on.

Dropping the count before calling into arch code on the error path avoids
that, and it's also what arch code sees in kvm_destroy_vm():

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -1292,9 +1292,11 @@ static struct kvm *kvm_create_vm(unsigned long type, const char *fdname)
 out_err_no_mmu_notifier:
 	kvm_disable_virtualization();
 out_err_no_disable:
+	/* As in kvm_destroy_vm(), arch code must not see any users. */
+	refcount_set(&kvm->users_count, 0);
 	kvm_arch_destroy_vm(kvm);
 out_err_no_arch_destroy_vm:
-	WARN_ON_ONCE(!refcount_dec_and_test(&kvm->users_count));
+	refcount_set(&kvm->users_count, 0);
 	for (i = 0; i < KVM_NR_BUSES; i++)
 		kfree(kvm_get_bus_for_destruction(kvm, i));
 	kvm_free_irq_routing(kvm);

That passes the same test (3/3).  I can send it as v2 with your
Suggested-by, or do you want to go with your version and sort out s390
differently?

Thanks,
Amirmohammad
