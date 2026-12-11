Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015653;
	b=N0H33jyeWsf8fhqObU/KJAjAVQ1nr78nkv16KacW7euRAoyRlG7RcLyGejyrOZ4CSRKb
	 dR1VwHuywXdZrfLQN1NBaHQe5VglvwTlrUwCORXFhS0JpbeVmjVlEqc8G+gFAyGXHacVH
	 HIm7Zqstjg24bVMJ/0g7i+M9TSr1yYZcwgiVEnIMMDcNsQgmkW2WdnVSau+COP7eAMagt
	 /WiJfSxAfZi5ox9ZGa2KbQ6vX/7Xv/aetRTGlH+JfIDFvrO+rpbEgklMEsGnvDg2EXOiX
	 maCreOXgigzJeXKPLVLEaBk5WYrp+FhYSVSjvUcMYJkEKupjyNLPQ0T+n62VKJX7utg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=D1Djy0uEDg2AS3MOrXYW0hZ4uxdnJjoKsXYm2DYD5kE=;
	b=v2/Swo2hQCioop++G4ULOC2x5CcjjWtNAwet2jp3MKfyj6E1Gr6GyHJe6JJf2MUQs25a
	 P6rclBx+qrNfoTYhe17O7wtsJs+r6s1ZqHjVXaq+kpYww/7Rj6QAjuxDhcTNqezzJ1x/D
	 sWrR30H2fyfkujdpYtWD+s8S9sv6TMj3gibnwj9mPbimH0Cw4xooBQweYNGihKhSApk6F
	 9+/AAFTDPA2P29AUMdLnLiG5aH5yat/cvw8YP3IPbHtl//HSkT6T0oEs7QbLZBNHTqvRy
	 NYGh2v9HS5VU35h/I0b/oyHj3czYrJs38/fsi1j/M/qja2jzxMwveiVqCb+5odCHcdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o62ifgH7;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B688606A689
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 19:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B688606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o62ifgH7
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a66so1056707c88.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 11:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015652; x=1797620452; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D1Djy0uEDg2AS3MOrXYW0hZ4uxdnJjoKsXYm2DYD5kE=;
        b=o62ifgH728+/Pxcpfjz0hk2WjHi3bSR4Kdz7nFo1ipEDftMFIrzWbiEsFJy4C/z0J1
         GabSV412c4WSLz0Few+gtNQBORcbGJK2vCsW4GQ97mhAMRx0ZnkbQ0BJ/TTgX8CPQ4F2
         Wyzouu2qGnu08/37+7vRykZ/cYT7y4RTX84Vk+KkISEK1PktNJmM8uKTUKrzNGy02UUm
         nnheFn+RfrFWJwLyJXeSLW0Tz/OMnj//O1y+Tezf6iOfUy812qtoNKZGccA6mYP7xsrI
         kZsCDahDhDOYknpQSgBCN5+1uG/jom8sNq+UJ0CMEXTR+m4TU//sm+l8tH/F9K6LN3jO
         wt8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015652; x=1797620452;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D1Djy0uEDg2AS3MOrXYW0hZ4uxdnJjoKsXYm2DYD5kE=;
        b=wq5kE/VOd6weH3Cc5/sQOB4TPvj2XQ+37hBdaWoSxhC8eNZzwFtT3yz4KGzv8OXaG0
         P0eecUuF7r2AgGicTZU2fq4bF27y6FNzfil59IitKSoS4fnHWUXMlAtYXiNxmlyPxucR
         m5Ktb/srWnYmdyzS+tZ1Tsv8EAuRs1r54UGNR8aV6tnq8ya6f7oNW9wv+hux4z/T3TPs
         +C/L75Os+bQNK8FEuU/+4L4yiyq1jc3+lCASq2XXezwE2QIPQvg8wRN7Iz+4Pyg4YJak
         +NFW5ZxrGzoyrKaMKZQJU8fm8llp32jW/YlZVKkWn9mu0rctJ/XHISSncdAL/PYJUozx
         nsIw==
X-Forwarded-Encrypted: i=1; AL+hErFgs8TH++n8AnF7FpQypqktvQOU9r4wOq9kSHLYIX3tcL8+TRdM+R46nQkQVr3UHeGZ+Ss=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gXghVcuPxNx9dErzRIa/8nNTjHKKv9HndX8hb/WH54reMTOmA
	BMgyNboXciDRw+Us0hcB98YOGxbkaN3cAjF38VzwzSW/ZhY//Ptd9Bn4PeLBhfdAmd7ceqDo7Vb
	71WvwRZ3HI1Lk0zewiht2V5O7tw==
X-Received: from dldyr14-n2.prod.google.com ([2002:a05:701b:450e:20b0:1b5:cb18:96e8])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b181:20b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b614d92196mr2983885c88.3.1797015652112;
 Fri, 11 Dec 2026 11:00:52 -0800 (PST)
Date: Fri, 11 Dec 2026 19:00:48 +0000
In-Reply-To: <20261211190049.1029532-1-almasrymina@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211190049.1029532-1-almasrymina@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211190049.1029532-3-almasrymina@google.com>
Subject: [PATCH v4 2/3] vfio: selftests: Add vfio_pci_find_mem_bar() helper
From: Mina Almasry <almasrymina@google.com>
To: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Simon Song <xinmengs@nvidia.com>, Matt Evans <matt@ozlabs.org>
Content-Type: text/plain; charset="UTF-8"

Add vfio_pci_find_mem_bar() to libvfio to locate a BAR (or range within
a BAR) of at least min_size bytes that behaves like ordinary memory and
can be safely read and written without device-specific side effects.

Detection is backed by a table of known devices, starting with QEMU's
pci-testdev (1b36:0005) BAR 2 when configured with membar=<size> and
membar-backed=on. To ensure a matched BAR is actually backed by real
memory (e.g., catching pci-testdev configured without membar-backed=on
instead of failing later in consumers), temporarily enable memory decode
if needed, verify complementary pattern write/read-back while restoring
the original value, and restore PCI_COMMAND afterward.

Suggested-by: David Matlack <dmatlack@google.com>
Cc: David Matlack <dmatlack@google.com>
Cc: Matt Evans <matt@ozlabs.org>
Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v3 -> v4:
- Validate that the matched BAR is actually backed by memory via
  write/read-back of complementary patterns (0x5a5a5a5a / 0xa5a5a5a5)
  with PCI_COMMAND_MEMORY temporarily enabled and restored, per Alex
  Williamson and David Matlack.
- Drop David Matlack's Reviewed-by tag given the new verification logic.

---
 .../lib/include/libvfio/vfio_pci_device.h     |  10 ++
 .../selftests/vfio/lib/vfio_pci_device.c      | 129 ++++++++++++++++++
 2 files changed, 139 insertions(+)

diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h b/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
index 0fc03bb79448..d3c712f49e1b 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
@@ -15,6 +15,13 @@ struct vfio_pci_bar {
 	void *vaddr;
 };
 
+struct vfio_pci_mem_bar {
+	struct vfio_pci_bar *bar;
+	void *vaddr;
+	u64 offset;
+	u64 size;
+};
+
 struct vfio_pci_device {
 	const char *bdf;
 	int fd;
@@ -164,6 +171,9 @@ static inline bool vfio_pci_device_match(struct vfio_pci_device *device,
 		(device_id == vfio_pci_config_readw(device, PCI_DEVICE_ID));
 }
 
+bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
+			   struct vfio_pci_mem_bar *mem_bar);
+
 const char *vfio_pci_get_cdev_path(const char *bdf);
 
 void vfio_pci_group_setup(struct vfio_pci_device *device, const char *bdf);
diff --git a/tools/testing/selftests/vfio/lib/vfio_pci_device.c b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
index 4165abc1a128..d6247ac8a926 100644
--- a/tools/testing/selftests/vfio/lib/vfio_pci_device.c
+++ b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
@@ -13,12 +13,14 @@
 #include <sys/mman.h>
 
 #include <linux/align.h>
+#include <linux/compiler.h>
 #include <linux/iommufd.h>
 #include <linux/kernel.h>
 #include <linux/limits.h>
 #include <linux/log2.h>
 #include <linux/mman.h>
 #include <linux/overflow.h>
+#include <linux/pci_ids.h>
 #include <linux/sizes.h>
 #include <linux/types.h>
 #include <linux/vfio.h>
@@ -243,6 +245,133 @@ static void vfio_pci_bar_unmap_all(struct vfio_pci_device *device)
 	}
 }
 
+#define PCI_DEVICE_ID_REDHAT_TEST	0x0005
+
+struct vfio_pci_mem_bar_desc {
+	u16 vendor_id;
+	u16 device_id;
+	u8 bar_index;
+	u64 offset;
+	u64 size;
+};
+
+static const struct vfio_pci_mem_bar_desc mem_bar_descs[] = {
+	/* QEMU pci-testdev with membar=<size>,membar-backed=on */
+	{
+		.vendor_id = PCI_VENDOR_ID_REDHAT,
+		.device_id = PCI_DEVICE_ID_REDHAT_TEST,
+		.bar_index = 2,
+	},
+};
+
+static bool vfio_pci_mem_bar_verify(struct vfio_pci_device *device,
+				    void *vaddr, u64 size)
+{
+	static const u32 patterns[] = { 0x5a5a5a5a, 0xa5a5a5a5 };
+	u32 *ptr = vaddr;
+	bool ok = true;
+	u32 orig;
+	u16 cmd;
+	size_t i;
+
+	if (size < sizeof(*ptr))
+		return false;
+
+	VFIO_ASSERT_TRUE(IS_ALIGNED((uintptr_t)vaddr, sizeof(*ptr)));
+
+	cmd = vfio_pci_config_readw(device, PCI_COMMAND);
+	if (!(cmd & PCI_COMMAND_MEMORY))
+		vfio_pci_config_writew(device, PCI_COMMAND,
+				       cmd | PCI_COMMAND_MEMORY);
+
+	orig = READ_ONCE(*ptr);
+	for (i = 0; i < ARRAY_SIZE(patterns); i++) {
+		WRITE_ONCE(*ptr, patterns[i]);
+		if (READ_ONCE(*ptr) != patterns[i]) {
+			ok = false;
+			break;
+		}
+	}
+	WRITE_ONCE(*ptr, orig);
+
+	if (!(cmd & PCI_COMMAND_MEMORY))
+		vfio_pci_config_writew(device, PCI_COMMAND, cmd);
+
+	return ok;
+}
+
+/**
+ * vfio_pci_find_mem_bar() - Find a memory-backed BAR range on a device
+ * @device: Device to search.
+ * @min_size: Minimum usable range size in bytes.
+ * @mem_bar: Output descriptor populated when a matching BAR range is found.
+ *
+ * Locate a BAR (or range within a BAR) of at least @min_size bytes from the
+ * table of known devices whose BAR behaves like ordinary memory and can be
+ * read and written without side effects. Validate that the BAR is backed by
+ * real memory via a write/read-back check while temporarily enabling memory
+ * decode if needed.
+ *
+ * Return: true if a verified memory-backed BAR range was found, false
+ * otherwise.
+ */
+bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
+			   struct vfio_pci_mem_bar *mem_bar)
+{
+	const u32 rw_mmap_flags = VFIO_REGION_INFO_FLAG_MMAP |
+				  VFIO_REGION_INFO_FLAG_READ |
+				  VFIO_REGION_INFO_FLAG_WRITE;
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(mem_bar_descs); i++) {
+		const struct vfio_pci_mem_bar_desc *desc = &mem_bar_descs[i];
+		struct vfio_pci_bar *bar;
+		void *vaddr;
+		u64 size;
+
+		if (!vfio_pci_device_match(device, desc->vendor_id,
+					   desc->device_id))
+			continue;
+
+		VFIO_ASSERT_LT(desc->bar_index, PCI_STD_NUM_BARS);
+		bar = &device->bars[desc->bar_index];
+
+		if ((bar->info.flags & rw_mmap_flags) != rw_mmap_flags)
+			continue;
+
+		VFIO_ASSERT_NOT_NULL(bar->vaddr);
+
+		if (bar->info.size <= desc->offset)
+			continue;
+
+		size = bar->info.size - desc->offset;
+		if (desc->size)
+			size = min(size, desc->size);
+
+		if (size < min_size)
+			continue;
+
+		vaddr = bar->vaddr + desc->offset;
+		if (!vfio_pci_mem_bar_verify(device, vaddr, size)) {
+			dev_info(device,
+				 "BAR %u offset 0x%llx failed memory check\n",
+				 desc->bar_index,
+				 (unsigned long long)desc->offset);
+			continue;
+		}
+
+		*mem_bar = (struct vfio_pci_mem_bar){
+			.bar = bar,
+			.vaddr = vaddr,
+			.offset = desc->offset,
+			.size = size,
+		};
+		return true;
+	}
+
+	return false;
+}
+
 void vfio_pci_config_access(struct vfio_pci_device *device, bool write,
 			    size_t config, size_t size, void *data)
 {
-- 
2.56.1.987.g2ec0ab4260-goog

