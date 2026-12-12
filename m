Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036979;
	b=R1yajjeMiiG0wftIlGILLxoLH1DaAYPwh3YVTXkSoJRGP/uecNFZ27FAEQUX2qtDQPi+
	 Sbseb/6PKCn52IiS6X/FLhmXtPHyZAoCUu0QAPdgK9s/o7qi+ZZ36oynfwA5N4eToH6NG
	 pequJkr5tB5bqG+0foL/GNtofSDHyz1qpqywFFYpXP4dRRrpodK2wUukd5IYy/NzLZl7M
	 +qomf4jKlKD5b1ZCjFex13Bh6zPbC7CQAQnsI18xaOrYGI2v3RKtJOlbKp+5d03SJji8T
	 dLFMf1LP7/rlo7PPSJa8oseLzPjnfEhFOnsCiyQ8vWvNff0NfdunKW2vvPCJPQ3atpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CcavFM3FjX/6TIEJe/6s3wPoRP38gbF7T4C4wTvFMdo=;
	b=G/Zu4SYYy5XsIiFTGrsW8mr99Td7PZmQ1bAgXMVwEI/XCzaAl/aqBjvG4ehb6LFz/LA4
	 TNIRVxNyP/eWM0qsb10zgAbAuGPezyossp8mqQ42CYrcgiP0LQpmxQDKTMUs8OKmV8r7k
	 Z6AofpvkmECXmQYo7qGX7A8kC/BlwWyhSHf0yQfF1SmMOD2xeNbHbqX6GhZKbYB/+uHuy
	 FlgFITcxaFO6B2elGNXLbS5Fi7FGkEIsV3/V+j1hH0qb+D8yJXW/z8TxDMtD7nJzKw+vK
	 vQownoZ/eA3m4nhqsoDynubE2eZpFrf+7SQSCUGTe7yD2Cc4Z4LcZ67Udl8tTSopG1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mtCiALXB;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8967D606A31D
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 00:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8967D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mtCiALXB
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f429e7f22eso19975ad.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 16:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797036978; x=1797641778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CcavFM3FjX/6TIEJe/6s3wPoRP38gbF7T4C4wTvFMdo=;
        b=mtCiALXBlZcCpKpG4oAUaRREY8ytdt/A7mNTK76Jx/cDRS9O3PEQqSZNRbGdC0x2h8
         7ciVUT7sqDSRY0XzhHViTCagxCRSuMcQt2NsGFNPmQdziCoM8cA7L9858AK9brQtNI5e
         6aAuqV1s05lhWjLbg9U5mQZVS7zjK+68RrEe7Qd7UF8aetc+YYYO6d6eU75kJtOhCbj6
         zi+BRjjHdBS3ASAbRapmLIq8Y/wkREwV9JKwh9F3KOaCLqt7ldswOsuQ+CzoYYuPCL+x
         0m8fWwGvDLsk2rtVq3e//jTOB4bdQHJf7avb0DlPy7Yf0Ff5UulBGoJmnPMd7LpRwrLe
         3pTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036978; x=1797641778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CcavFM3FjX/6TIEJe/6s3wPoRP38gbF7T4C4wTvFMdo=;
        b=P7rwavny9d/yGP+nb6coQ/1yct+5FMslfbwABtWB7FwstG9W56I8v2eZ2SU73JS5tm
         BJWPlHUOBMLdep4jdZAQjaeRLQQCwBuuuEWfp3qEy+UGNNDN4aTV9zPFq43bRkqyzxqc
         PA2k53mANLr3QMCqHmY6zEbuHuwhV2kufN9H5vw1ArzpDxCuATLXHul12jY/lat1BvTr
         wJrvqNJAHNZjWgDSAzr5qXQaaCY6QHvWdmpU3GRd3kNdxKwVnTOs9VkPMYQ2kJ1YDgdU
         OjhkWpAeflKQ4m6GO04xZqEVj50YSeGtz97UWBd2yOAMAgwsyM5XxGoreuvl00IePmkq
         gcdQ==
X-Forwarded-Encrypted: i=1; AL+hErHs9Tv+p665qYn9cpGF+A6U7po9sPJvcS9renD6c9E4OwU+fOphyUuWJ48xFQmQXspqDGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO62bRnGLMtdY/y3mmJQV2EPsbM1+LP9B9Z9BXHvSsDWL4gX5U
	yaBLVoU9QMXMt/KPT4yxuYhr2F8LGwBwOMhtctGYbJODWsDqmtqSYggCUTNk5i8IC/45CkQPGaQ
	HejB1Yw==
X-Gm-Gg: AZFdTZdyufZHimKwHNjBDREaz2LjdWGpjCLpEygQ6Z7+BA7IS5XNTTUvhjVoW4B2ikU
	LH2WvJcvhpwNylvxXkH+IoOMR2GIuWjOmAEgL0sPKfqV9SnTGw88Gu4iSYoBgyno6K8dOHfyqGU
	dgAL0Jroo3Dppjn2W50mbO3TDOhaNehDa82JWMY3lmN5TJmB8XC8EZKRQ8Wbd9Q3UrYtzlq93VI
	coAcmamd3lWwNY0+CYbQAABpu3qDXjrNNREkJ32DUZNRyazX9xlCHZZvNgomNuYGJQlRfMBQKHC
	80sup1SVLIiaoMjDP3J3PDkpTnK38Xz8iqzkDiwJrKfwUYadHNRLygUea4Ei3IoLl/KU8ZU9duL
	lh20LFiV9ZpVnELM6mLd9SwY+rwj69PSwWutZcT4VvrLPsL6uJYMZ7aoRPcPahVPoN4Vq4sKBnQ
	cdTR/AwkBJmiK2mLnekooifpcChaOTrFX1p2EQMdQiOZtANlUCdWwCw14ttXDy366g9FO8j7o6L
	ee+8gzA/r/BwYsQ5cswp3vgkKSR9oFa0thtdCJ3PhvYXDj7pKHIXh5PLSuct8zGr5zXy/ciAhXX
	hFXvpTusWoeUg4tPvvHrBC9GrKI4Zz/a1EPEh7ayx5vWXJsJA2zi/J3msADZ940b9VOxwUrCa7/
	QpZCDxo/p+8+J
X-Received: by 2002:a17:902:dad2:b0:2ea:1fa0:8068 with SMTP id d9443c01a7336-2f49b356a2bmr1303065ad.16.1797036977177;
        Fri, 11 Dec 2026 16:56:17 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c8b55esm2437138a12.22.2026.12.11.16.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:56:16 -0800 (PST)
Date: Fri, 11 Dec 2026 16:56:12 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Raghavendra Rao Ananta <rananta@google.com>, 
	Simon Song <xinmengs@nvidia.com>, Matt Evans <matt@ozlabs.org>
Subject: Re: [PATCH v4 2/3] vfio: selftests: Add vfio_pci_find_mem_bar()
 helper
Message-ID: <20261212004547.GA1084876.vipinsh@google.com>
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-3-almasrymina@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211190049.1029532-3-almasrymina@google.com>

On Fri, Dec 11, 2026 at 07:00:48PM +0000, Mina Almasry wrote:
> Add vfio_pci_find_mem_bar() to libvfio to locate a BAR (or range within
> a BAR) of at least min_size bytes that behaves like ordinary memory and
> can be safely read and written without device-specific side effects.
> 
> Detection is backed by a table of known devices, starting with QEMU's
> pci-testdev (1b36:0005) BAR 2 when configured with membar=<size> and
> membar-backed=on. To ensure a matched BAR is actually backed by real
> memory (e.g., catching pci-testdev configured without membar-backed=on
> instead of failing later in consumers), temporarily enable memory decode
> if needed, verify complementary pattern write/read-back while restoring
> the original value, and restore PCI_COMMAND afterward.
> 
> Suggested-by: David Matlack <dmatlack@google.com>
> Cc: David Matlack <dmatlack@google.com>
> Cc: Matt Evans <matt@ozlabs.org>
> Signed-off-by: Mina Almasry <almasrymina@google.com>
> ---
> v3 -> v4:
> - Validate that the matched BAR is actually backed by memory via
>   write/read-back of complementary patterns (0x5a5a5a5a / 0xa5a5a5a5)
>   with PCI_COMMAND_MEMORY temporarily enabled and restored, per Alex
>   Williamson and David Matlack.
> - Drop David Matlack's Reviewed-by tag given the new verification logic.
> 
> ---
>  .../lib/include/libvfio/vfio_pci_device.h     |  10 ++
>  .../selftests/vfio/lib/vfio_pci_device.c      | 129 ++++++++++++++++++
>  2 files changed, 139 insertions(+)
> 
> diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h b/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
> index 0fc03bb79448..d3c712f49e1b 100644
> --- a/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
> +++ b/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
> @@ -15,6 +15,13 @@ struct vfio_pci_bar {
>  	void *vaddr;
>  };
>  
> +struct vfio_pci_mem_bar {
> +	struct vfio_pci_bar *bar;
> +	void *vaddr;
> +	u64 offset;
> +	u64 size;
> +};
> +
>  struct vfio_pci_device {
>  	const char *bdf;
>  	int fd;
> @@ -164,6 +171,9 @@ static inline bool vfio_pci_device_match(struct vfio_pci_device *device,
>  		(device_id == vfio_pci_config_readw(device, PCI_DEVICE_ID));
>  }
>  
> +bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
> +			   struct vfio_pci_mem_bar *mem_bar);
> +
>  const char *vfio_pci_get_cdev_path(const char *bdf);
>  
>  void vfio_pci_group_setup(struct vfio_pci_device *device, const char *bdf);
> diff --git a/tools/testing/selftests/vfio/lib/vfio_pci_device.c b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
> index 4165abc1a128..d6247ac8a926 100644
> --- a/tools/testing/selftests/vfio/lib/vfio_pci_device.c
> +++ b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
> @@ -13,12 +13,14 @@
>  #include <sys/mman.h>
>  
>  #include <linux/align.h>
> +#include <linux/compiler.h>
>  #include <linux/iommufd.h>
>  #include <linux/kernel.h>
>  #include <linux/limits.h>
>  #include <linux/log2.h>
>  #include <linux/mman.h>
>  #include <linux/overflow.h>
> +#include <linux/pci_ids.h>
>  #include <linux/sizes.h>
>  #include <linux/types.h>
>  #include <linux/vfio.h>
> @@ -243,6 +245,133 @@ static void vfio_pci_bar_unmap_all(struct vfio_pci_device *device)
>  	}
>  }
>  
> +#define PCI_DEVICE_ID_REDHAT_TEST	0x0005
> +
> +struct vfio_pci_mem_bar_desc {
> +	u16 vendor_id;
> +	u16 device_id;
> +	u8 bar_index;
> +	u64 offset;
> +	u64 size;
> +};
> +
> +static const struct vfio_pci_mem_bar_desc mem_bar_descs[] = {
> +	/* QEMU pci-testdev with membar=<size>,membar-backed=on */
> +	{
> +		.vendor_id = PCI_VENDOR_ID_REDHAT,
> +		.device_id = PCI_DEVICE_ID_REDHAT_TEST,
> +		.bar_index = 2,
> +	},
> +};
> +
> +static bool vfio_pci_mem_bar_verify(struct vfio_pci_device *device,
> +				    void *vaddr, u64 size)
> +{
> +	static const u32 patterns[] = { 0x5a5a5a5a, 0xa5a5a5a5 };
> +	u32 *ptr = vaddr;
> +	bool ok = true;
> +	u32 orig;
> +	u16 cmd;
> +	size_t i;
> +
> +	if (size < sizeof(*ptr))
> +		return false;
> +
> +	VFIO_ASSERT_TRUE(IS_ALIGNED((uintptr_t)vaddr, sizeof(*ptr)));
> +
> +	cmd = vfio_pci_config_readw(device, PCI_COMMAND);
> +	if (!(cmd & PCI_COMMAND_MEMORY))
> +		vfio_pci_config_writew(device, PCI_COMMAND,
> +				       cmd | PCI_COMMAND_MEMORY);

For style consistency we should use vfio_pci_cmd_set()/clear() helpers
provided by vfio_pci_device.h. In this case it adds extra config read
but I think it will have negligible impact.

You will still need to read config first, and guard set/clear similarly. 

> +
> +	orig = READ_ONCE(*ptr);
> +	for (i = 0; i < ARRAY_SIZE(patterns); i++) {
> +		WRITE_ONCE(*ptr, patterns[i]);
> +		if (READ_ONCE(*ptr) != patterns[i]) {
> +			ok = false;
> +			break;
> +		}
> +	}
> +	WRITE_ONCE(*ptr, orig);
> +
> +	if (!(cmd & PCI_COMMAND_MEMORY))
> +		vfio_pci_config_writew(device, PCI_COMMAND, cmd);
> +
> +	return ok;
> +}
> +
> +/**
> + * vfio_pci_find_mem_bar() - Find a memory-backed BAR range on a device
> + * @device: Device to search.
> + * @min_size: Minimum usable range size in bytes.
> + * @mem_bar: Output descriptor populated when a matching BAR range is found.
> + *
> + * Locate a BAR (or range within a BAR) of at least @min_size bytes from the
> + * table of known devices whose BAR behaves like ordinary memory and can be
> + * read and written without side effects. Validate that the BAR is backed by
> + * real memory via a write/read-back check while temporarily enabling memory
> + * decode if needed.
> + *
> + * Return: true if a verified memory-backed BAR range was found, false
> + * otherwise.
> + */
> +bool vfio_pci_find_mem_bar(struct vfio_pci_device *device, u64 min_size,
> +			   struct vfio_pci_mem_bar *mem_bar)
> +{
> +	const u32 rw_mmap_flags = VFIO_REGION_INFO_FLAG_MMAP |
> +				  VFIO_REGION_INFO_FLAG_READ |
> +				  VFIO_REGION_INFO_FLAG_WRITE;
> +	size_t i;
> +
> +	for (i = 0; i < ARRAY_SIZE(mem_bar_descs); i++) {
> +		const struct vfio_pci_mem_bar_desc *desc = &mem_bar_descs[i];
> +		struct vfio_pci_bar *bar;
> +		void *vaddr;
> +		u64 size;
> +
> +		if (!vfio_pci_device_match(device, desc->vendor_id,
> +					   desc->device_id))
> +			continue;
> +
> +		VFIO_ASSERT_LT(desc->bar_index, PCI_STD_NUM_BARS);
> +		bar = &device->bars[desc->bar_index];
> +
> +		if ((bar->info.flags & rw_mmap_flags) != rw_mmap_flags)
> +			continue;
> +
> +		VFIO_ASSERT_NOT_NULL(bar->vaddr);
> +
> +		if (bar->info.size <= desc->offset)
> +			continue;
> +
> +		size = bar->info.size - desc->offset;
> +		if (desc->size)
> +			size = min(size, desc->size);
> +
> +		if (size < min_size)
> +			continue;
> +
> +		vaddr = bar->vaddr + desc->offset;
> +		if (!vfio_pci_mem_bar_verify(device, vaddr, size)) {
> +			dev_info(device,
> +				 "BAR %u offset 0x%llx failed memory check\n",
> +				 desc->bar_index,
> +				 (unsigned long long)desc->offset);
> +			continue;
> +		}
> +
> +		*mem_bar = (struct vfio_pci_mem_bar){
> +			.bar = bar,
> +			.vaddr = vaddr,
> +			.offset = desc->offset,
> +			.size = size,
> +		};
> +		return true;
> +	}
> +
> +	return false;
> +}
> +
>  void vfio_pci_config_access(struct vfio_pci_device *device, bool write,
>  			    size_t config, size_t size, void *data)
>  {
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
