Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879916;
	b=lUWzJldNab6nfxInMaKHfYRVC22wvmLJnw04wWMFylN8127TMkm3BNnY97zJ8kDb3Hi1
	 1SaQYehBIJJcNqwpMhDfoaF0TD9Sur7SI/bRIKXHWQe5Vl1NOFR1a5Rft9/4MD4cuSjid
	 4y55A8sHY27SlClN2DbNsspz1Kh6BqZTGSyomRsvZV89YqpoDIT3bF1vSHFq09hvwG+ZV
	 /z0pZAAYOcVlniyaIyzadaKS25Pn6eP8xnIjvklCg9mgCG1dH1qaSL2MaD+e7tjSVb6T6
	 +xitKYoYcZ1Sltby/R0gsOXhaYxzmiItTZ8EVwd8UfDqAKhG8N6Xy48zwH+FQkBJ/KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879916;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=Tgs8QImguIAAxvCcLfX3QcoWsWzh8Hxi3vTZPf4zQHw=;
	b=YkkSFJ1fXrzhamKtCgrLbT8RXXPp8B9rZBITCkWdEarCDXE+j5387gHtvM4HEybsjQAW
	 krkO9x79DdmKd1xonHp9VjnYt4++nrhJOxfSVKVIkVxPqupaKIaXmJzScvqbbV6BPDtn6
	 5DIqAH/IMTLD+AUOu4LlWFvEVYWk3y6jttyY8ciAHmOx3AoqYAep5WnXr89M7OLNakP7p
	 F+ohEYJ8GNiY9XP+aUD2iiDp7kb0b9K0yjkL5LOYfWQkH4AhVKa4YMEzpuOma57UGuVmu
	 PAbRdZ3eqeZhJRD6CtuLF5qalCPpCpFw7vJTqUmtJynpG5tIk6Ndqiii6Q2xK2JmlDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iIIjSAw5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B78C606AB39
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 19:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B78C606AB39
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iIIjSAw5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797879914;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Tgs8QImguIAAxvCcLfX3QcoWsWzh8Hxi3vTZPf4zQHw=;
	b=iIIjSAw5EXB3uw53LaNzK3dHAuvEry2EjjnYEOcvBNzUBX/Ckl0SgT5dBYSoDBLnGTHD5R
	u6DGCcZ/BWkTEveSWBcNghfJz1eQ6yBPRvYhZNl26E3DrTF1pf7G/rHwZBLNp8IX/ELS4m
	DjR7YsgSLTPeRFKAdPIynr5D4LQ6SoY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-231-8jL-74ceO4-Jn6fvn2MEeA-1; Mon,
 21 Dec 2026 19:05:00 +0000
X-MC-Unique: 8jL-74ceO4-Jn6fvn2MEeA-1
X-Mimecast-MFC-AGG-ID: 8jL-74ceO4-Jn6fvn2MEeA_1797879898
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CBD7F1800366;
	Mon, 21 Dec 2026 19:04:58 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6F9791800488;
	Mon, 21 Dec 2026 19:04:57 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] KVM: Uaccess hardening for 7.5
Date: Mon, 21 Dec 2026 20:04:55 +0100
Message-ID: <20261221190455.223281-1-pbonzini@redhat.com>
In-Reply-To: <fe852e0c-2969-4f60-9f90-a49e46a62447@redhat.com>
References: <20261216042525.65520-1-seanjc@google.com> <20261216042525.65520-7-seanjc@google.com> <CABgObfYcFxejfqmJ7WT457b5_iLgFNqKggrEBe9_fLmeCKZYYg@mail.gmail.com> <aylmoP_8pokydSvB@seanjc-mac.roam.internal> <fe852e0c-2969-4f60-9f90-a49e46a62447@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On Mon, 21 Dec 2026 20:01:43 +0100, Paolo Bonzini wrote:
>> The resolution in kvm/queue is wrong.  Looks like you clobbered the changes from:
>> 
>>    fca5e4804655 ("KVM: Set mn_active_invalidate_count when the VM's mm is released")
>>    fd00a80aa395 ("KVM: WARN if there are in-flight memslot updates when a VM's process exits")
>
> Yes, I did.  It is fixed now (generally I do check against linux-next 
> after finishing the pulls, but this time I just wanted to get a test 
> kernel and it was late on Friday...).

Here is the diff between the incorrect resolution and the correct one, FWIW:

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 9b86c9eb227c..93bd8526ba8e 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -1376,11 +1376,16 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	 * kvm_mmu_invalidate_range_end(), so kvm->mn_active_invalidate_count must
 	 * have been elevated further by kvm_mmu_notifier_invalidate_range_start().
 	 */
-	WARN_ON_ONCE(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
-	if (kvm->mn_active_invalidate_count)
-		kvm->mn_active_invalidate_count = 0;
-	else
-		WARN_ON_ONCE(kvm->mmu_invalidate_in_progress);
+	WARN_ON_ONCE(kvm->mn_active_invalidate_count < 1 + !!kvm->mmu_invalidate_in_progress);
+
+	/*
+	 * Squash the invalidate count so that arch code can update memslots
+	 * as part of VM destruction.
+	 *
+	 * TODO: Drop this once KVM x86 no longer relies on setting internal
+	 *       memslots to munmap() the corresponding VMAs.
+	 */
+	kvm->mn_active_invalidate_count = 0;
 	kvm_destroy_memslots(kvm);
 
 	kvm_arch_destroy_vm(kvm);


Commit dac9b004693f68b02a2848ead4a70c190233fdb2 is now at kvm/next too,
not just queue.

Paolo

