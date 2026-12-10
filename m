Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869956;
	b=YmfNaoJNBS80Rgt+Rv97BjiGxI6/62OEY39qLBMA4H90aHUNm0VBqlKWGmvhxOJ1vzSu
	 WIz5InWUUrCS7AaPBtvtEpNJQ4GMq6Ej47/VwzmypaDf/zu7R8N6iKMt7kgUfmGzDgnEA
	 /oPPXUWzhPiselxgungjD7zLbLEsQWK3ppL3IpYHRVRuPWEmCsUIFglv29K0oUbVBPycv
	 FCiCmHObXLrIzNgDWcR9Q2Ybd3/wghEw+VjhahdjzJpyUO1x+BT3Zi8mq7JSUD4TcmnjI
	 oYAWdPnr14M3z47wWVv3JonKB23hdsMWkZSYjKvcBSSExEJbL7O2ji3BNrOImmYIeVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869956;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=9mf7x3QD9VnSBcAF9+VBMeJInvG8JIJMfOXWVkL1mnc=;
	b=sH0bQOu9VPduSF6zVfMtzYotqZpLQjyhLCq1cLpkd3fvge9cCiXTSR5tdEPicmG9aXJP
	 SLxJQnc3TtOPAqKh8ZYQM35SFVOLsRW0ok3rPRaTAp35NVBB1rhmpp4SMelDiYVQ2hnl5
	 3ewutSqQ09/taT/GA0xk2B/UdqyQIpn1EN0how3azwyoixNiuKrcOlyLQH37osC00eYMR
	 obZPYY872d9tl2zWPpPezi9XrL72JCJ0CwXphkC2jODjnzx1mI1qLhbL/elIPb58vkKX1
	 TzUBzEAtZtKgiN4q9dhBlrDyeXRx9oMNZpSUtsYwh1Nv/p/1on7R9Yfxt3B8sRp4kQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=huawei.com;
	spf=pass smtp.mailfrom=h-partners.com;
	dkim=pass header.d=h-partners.com header.i=@h-partners.com header.a=rsa-sha256 header.s=dkim header.b=kaa3+YXN;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8B6606A329
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 02:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C8B6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=h-partners.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=h-partners.com header.i=@h-partners.com header.a=rsa-sha256 header.s=dkim header.b=kaa3+YXN
dkim-signature: v=1; a=rsa-sha256; d=h-partners.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=9mf7x3QD9VnSBcAF9+VBMeJInvG8JIJMfOXWVkL1mnc=;
	b=kaa3+YXNJ+Mi+PSQBxsA0OHkX0MU8s8iI6myRECDJwd1lP+noYv9Tr03UqV87ky0WatUKczhf
	dAl/iXwoffRARNPAChlyHCQeuTxKaMNgKTe+Ygl78dwR1GHc/ZEHydUYuFsEzfsx9xJ1OJdme8o
	p5UsAXCt8WbHNiOcOakK4SU=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jlGsQ4b5GzmV6g;
	Thu, 10 Dec 2026 10:30:50 +0800 (CST)
Received: from whupemo200002.china.huawei.com (unknown [7.152.184.22])
	by mail.maildlp.com (Postfix) with ESMTPS id 03D5A40563;
	Thu, 10 Dec 2026 10:32:26 +0800 (CST)
Received: from huawei.com (10.67.174.78) by whupemo200002.china.huawei.com
 (7.152.184.22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:32:25 +0800
From: Yi Yang <yiyang13@huawei.com>
To: <pbonzini@redhat.com>, <seanjc@google.com>, <oupton@kernel.org>
CC: <kvm@vger.kernel.org>, <lujialin4@huawei.com>, <yiyang13@huawei.com>
Subject: [PATCH] KVM: debugfs: fix use-after-free in kvm_debugfs_release()
Date: Thu, 10 Dec 2026 02:14:19 +0000
Message-ID: <20261210021419.2232406-1-yiyang13@huawei.com>
X-Mailer: git-send-email 2.25.1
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
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemo200002.china.huawei.com (7.152.184.22)

kvm_create_vm_debugfs() allocates each kvm_stat_data and publishes it with
debugfs_create_file() in the same loop.  A published file can be opened
right away, and its inode->i_private then points at that stat_data, so if a
later kzalloc() fails the error path frees objects that userspace already
holds a reference to.  debugfs calls ->release() unconditionally, so
closing such a file dereferences freed memory in kvm_debugfs_release():

  BUG: KASAN: slab-use-after-free in kvm_debugfs_release+0x110/0x114
  Read of size 8 at addr ffff00000fab1bc0 by task repro/69

  Call trace:
   kvm_debugfs_release+0x110/0x114
   full_proxy_release+0x94/0x124
   __fput+0x280/0x8b8
   __arm64_sys_close+0x70/0xc0

  Allocated by task 68:
   __kmalloc_cache_noprof+0x16c/0x3e0
   kvm_dev_ioctl+0xedc/0x12d0

  Freed by task 68:
   kfree+0x124/0x418
   kvm_destroy_vm_debugfs+0x108/0x1c4
   kvm_dev_ioctl+0xb24/0x12d0

  The buggy address belongs to the object at ffff00000fab1bc0
   which belongs to the cache kmalloc-cg-32 of size 32

kvm_get_kvm_safe() only protects the struct kvm, and debugfs_file_get()
only covers ->open(), never an already open file's ->release().

Allocate every stat_data up front and only publish it once all of the
allocations have succeeded, so that every failure point precedes any
publication.

As a defense-in-depth measure, also clear ->debugfs_dentry and
->debugfs_stat_data on teardown, so that an accidental repeated call
cannot free the same objects twice.

Fixes: b74ed7a68ec1 ("KVM: Actually create debugfs in kvm_create_vm()")
Cc: stable@vger.kernel.org
Signed-off-by: Yi Yang <yiyang13@huawei.com>
---
 virt/kvm/kvm_main.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index be9f4cc6e2ed..b0075aaeefa6 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -1018,11 +1018,15 @@ static void kvm_destroy_vm_debugfs(struct kvm *kvm)
 		return;
 
 	debugfs_remove_recursive(kvm->debugfs_dentry);
+	kvm->debugfs_dentry = ERR_PTR(-ENOENT);
 
 	if (kvm->debugfs_stat_data) {
-		for (i = 0; i < kvm_debugfs_num_entries; i++)
+		for (i = 0; i < kvm_debugfs_num_entries; i++) {
 			kfree(kvm->debugfs_stat_data[i]);
+			kvm->debugfs_stat_data[i] = NULL;
+		}
 		kfree(kvm->debugfs_stat_data);
+		kvm->debugfs_stat_data = NULL;
 	}
 }
 
@@ -1071,9 +1075,6 @@ static int kvm_create_vm_debugfs(struct kvm *kvm, const char *fdname)
 		stat_data->desc = pdesc;
 		stat_data->kind = KVM_STAT_VM;
 		kvm->debugfs_stat_data[i] = stat_data;
-		debugfs_create_file(pdesc->name, kvm_stats_debugfs_mode(pdesc),
-				    kvm->debugfs_dentry, stat_data,
-				    &stat_fops_per_vm);
 	}
 
 	for (i = 0; i < kvm_vcpu_stats_header.num_desc; ++i) {
@@ -1086,7 +1087,19 @@ static int kvm_create_vm_debugfs(struct kvm *kvm, const char *fdname)
 		stat_data->desc = pdesc;
 		stat_data->kind = KVM_STAT_VCPU;
 		kvm->debugfs_stat_data[i + kvm_vm_stats_header.num_desc] = stat_data;
-		debugfs_create_file(pdesc->name, kvm_stats_debugfs_mode(pdesc),
+	}
+
+	/*
+	 * Everything below this point must not fail.  debugfs_create_file()
+	 * publishes stat_data to userspace through inode->i_private, so once
+	 * the first file exists a later failure would have to free an object
+	 * that an already open file still points at -- kvm_debugfs_release()
+	 * would then dereference freed memory.
+	 */
+	for (i = 0; i < kvm_debugfs_num_entries; i++) {
+		stat_data = kvm->debugfs_stat_data[i];
+		debugfs_create_file(stat_data->desc->name,
+				    kvm_stats_debugfs_mode(stat_data->desc),
 				    kvm->debugfs_dentry, stat_data,
 				    &stat_fops_per_vm);
 	}
-- 
2.25.1

