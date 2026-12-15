Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315284;
	b=f/d+UUUZekZWj2ujh/7nR9Xslm7T+B3JzG8IPkeSJ1wM/xEaZcW1GtSEJQ5rao8rhObG
	 /Z8xwVrKOCAUNLgiU1X1qMne5v2Mv0A7L4vFAas0PbuKbHqbq4Ua8tXix5KVfLiQAE+BW
	 eAuJTLklaaTzgH2UcOZ5qTNFFs1jtBJbj3tE8CsvIbFAEwEVk2rgUPPrRynOFrUN/Osww
	 vz7yNpAwj5FYBSV33KM+C297RHsgy1okXV2qUFh7SK7ajORmBp6TJ5qxBTJxgptuy/5UY
	 6JENFxtGXwdh4YfAZjRUs6IZiOM2Fyd1Av00u6bPlR8hYJ5obPschWeZHz5mUcY+shA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Mf5sb9DrYGMjjp93azl4ZvtoT5kbkBt34XHlL1kWShw=;
	b=G3BnMUqRI1a5DcC/3pEaqkKU0TgkAcJy/CN4yEITKHmq4JcDmac1M32SsWegVTCfamWr
	 7JFP0SzjBa2xMr4g8QJt8GJuqGsTiMNc2mzgZcxlGQGtYZI2KJ4tg3lDLwP7rOhqQtCXb
	 vzBTF2cq3IiuHHP/7fqANpDQJGhfvLMdqOpY7ZFcx2LvFu6a+RXLQ+IBBFY7XnLZRR/wA
	 f+X5eog1J1/eCab2v00thVlXcykOtEwQEf3bAprKRyXm6wCUV5jCV6t7DXfQEGu4hLHcK
	 8xwPX4jQHfW8XJHnlqU8V/KWacpEN5ein6R91mVvuGw7Q4xYcMyWRWwh7KkPP73njRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crusoe.ai;
	spf=pass smtp.mailfrom=crusoe.ai;
	dkim=pass header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=eC7lFDYE;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BA1606A324
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 06:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4BA1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=eC7lFDYE
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so295735b3a.0
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 22:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1797315283; x=1797920083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mf5sb9DrYGMjjp93azl4ZvtoT5kbkBt34XHlL1kWShw=;
        b=eC7lFDYEXuesYnT4nQ1/1iAUyrTkkXLAAdLyTE7VZk2TYf+mJbcs0ev5R0BwoEO5I6
         aiqRHZfsh+70zj0dLHxUfsWfvEVTmeIibpKj7QniN2ei9A2L7rXDM317WYC5nvzDI3N3
         OxyPWQZ19dqQaRd/Qoa1CFr6LDq7bAj7RnZbST+al/wQQ7IfabffMLhqUNw0J//g9Xkm
         K8UdhUQALvEU1pv1V6h8/RYtcm4kbw74sNkyQuAAKhpQ40/CQWQwpN6nlr8XZzZzIHYF
         KHLNBXKFZj5dx0BbWlM80wBoaha16iq2GTSWDnSVFKR6En9q+iz+OEGpDX9kCrSDZDFi
         aqgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315283; x=1797920083;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mf5sb9DrYGMjjp93azl4ZvtoT5kbkBt34XHlL1kWShw=;
        b=uMnuTpHtwRnBT5YPlpLPaFs36SiEVrFisHNJ0grzCwdFnISrpI6uft1LPXW4EBzEDk
         JjEbgIKhZp+sl0WOZEcBDzdeNw898nC/hGZJnMTUpR+SF5BeK0JxUYdbs/AwqJyNhdKF
         ZczIzB5x7QB+A3KafnIWl81zB+Tc26cElFX9HNpGWvDCq2+EfdQWOhPPxTyeWgT+gRXI
         Jka2NYjinMrxnIBviVcnvQ1kNQuntFk9PoofAG8X+7+GCDXs0/bsxwefh7YIYMLLDoEu
         AWyIKaGY0MAixPbvhMMFh2PMYIiU6/jPcfRtqjEspLX+X++A+87SuipcvSkyB/AYUkXZ
         qvNQ==
X-Forwarded-Encrypted: i=1; AL+hErE/O32QZsbPYR0pkv2H5ijXiAPT2i4hG2MvZ8sVc5+5POLDtcacUjgSpLpMqELEG+hZawg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSeRBFtVgPGeG/dwnrGtNgqwrHGD9ShnvVmQeCse+bzYTbMtwq
	mnFQltsz6eeGg8HqSh571UnjaTdARiDSEEK8S/GPoizGBWplDXcn/ab5oJdwTkO4AJw=
X-Gm-Gg: AZFdTZeuPTCUYIKxEgOPY5HkLvDs/KkqlZJXfod9QGBi/00E1CNoOdg12cTF0gcVXBi
	itX3IOQ4BIVdwVLH3HU3cqMpSjY7xY+gH7qpx38QKrTeuL3IhmtqH+bGqTtVQfibb/4sbUZI7b/
	Mht+K1yRbAolV9PgQjYoNS0qQqqQ4bCS9qRPRifnawtX4fqLek0jBU1KgoyMYUqmyXRvh1/gZmj
	PqQQ/pvukUWanbM2NYeKyKBobM0KkLiU4QFhb0GdgS1wJPRpSdCXCb0cMSHDTzSDuKOE9V8agSM
	lrBrtq1bv35cIxCZLxKcSCzlxt+TvJwrVKL3l77EHxEwhzea07QGPVdWi5KxQF/5dlH3EqA2Qvo
	DVvDMJCj96NNsttEWMxFC7ZWgX7XeCQBa29ZEs+2ak64CbqH61FDFu8BfSEardGvycc4AXRCIxE
	4m6cjZNEbVaOajj0kwGBVtCNWjj4CR8qBupD9qjgQnv4wdIphJy08P5Lq+QA0co4Xhprmj/Q/mw
	SzmgOXJEiWcbRWOgS7MyBDswc6NZHKjbPueUzeMPuJ4gy0HcveQ64VRI1jz+J73obXTmorxQpIT
	X+PJufGlNcwdHMqcs4SRtP5Tc+Q6HLCcESU4xo1UgMhV7Y+sBy9NfyA5j79NtWVWmPHMXRYQrC5
	xOa23+fSDYdt/RjqZBmSqUXH2itw=
X-Received: by 2002:a05:6a00:182a:b0:8e0:91dc:9944 with SMTP id d2e1a72fcca58-8e9ea5d81bcmr6524119b3a.25.1797315282996;
        Mon, 14 Dec 2026 22:14:42 -0800 (PST)
Received: from MBP-Saravanan-D.civet-hops.ts.net ([2405:201:e012:b159:a1:2265:a312:b8e3])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703a0esm827891b3a.17.2026.12.14.22.14.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 22:14:42 -0800 (PST)
From: Saravanan D <saravanand@crusoe.ai>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	liveupdate@lists.linux.dev,
	Ackerley Tng <ackerleytng@google.com>,
	Alexander Graf <graf@amazon.com>,
	Anthony Yznaga <anthony.yznaga@oracle.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Chenghao Duan <duanchenghao@kylinos.cn>,
	Chris Down <chris@chrisdown.name>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	David Hildenbrand <david@kernel.org>,
	David Matlack <dmatlack@google.com>,
	David Woodhouse <dwmw2@infradead.org>,
	James Gowans <jgowans@amazon.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	Maximillian Heyne <mheyne@amazon.de>,
	Mike Rapoport <rppt@kernel.org>,
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Pranjal Shrivastava <praan@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Praveen Kumar <kpraveen.lkml@gmail.com>,
	Sagi Shahar <sagis@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Tarun Sahu <tarunsahu@google.com>,
	Tycho Andersen <Tycho.Andersen@amd.com>,
	Vipin Sharma <vipinsh@google.com>,
	Vishal Annapurve <vannapurve@google.com>,
	Zhu Yanjun <yanjun.zhu@linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Rientjes <rientjes@google.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Ingo Molnar <mingo@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Kevin Tian <kevin.tian@intel.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Paul Turner <pjt@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Sean Christopherson <seanjc@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	x86@kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chao Gao <chao.gao@intel.com>,
	Dan Williams <djbw@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	James Morse <james.morse@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Will Deacon <will@kernel.org>
Subject: Re: [RFC v2] OrphanVM: The Caretaker approach for Live Update
Date: Mon, 14 Dec 2026 22:14:11 -0800
Message-ID: <20261215061416.27322-1-saravanand@crusoe.ai>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207040844.3940737-1-tatashin@kernel.org>
References: <20261207040844.3940737-1-tatashin@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Pasha,

Thanks for writing this up. I raised this on Dec 14,2026 Hypervisor Live
Update call and I am following up here so the questions are on the list
with the relevant parts of the RFC next to it.

On Sun, Dec 06, 2026 at 11:08:43PM -0500, Pasha Tatashin wrote:
> Management Gap: the interval in which the host has no functioning
> control plane: from MO1 starting kexec until MO2 is ready to take the
> VMs back. With LC1..LCn, the VMs keep running through it.

[...]

> The invariant keeps the rest of the design simple. Device, IOMMU and
> interrupt-remapping state have exactly one owner chain, MO1 -> KHO ->
> MO2, and LC is not on it.

[...]

> LC services the data plane. It cannot perform control-plane hardware
> accesses: PCI config-space writes, FLR or reset, MSI-X vector
> reconfiguration, host-backed storage or network I/O, and host-managed
> guest memory allocation (page faults on unpopulated or overcommitted
> memory).

The three cases that follow this paragraph are all requests that the
guest or the VMM starts, and each one is either deferred, absorbed by a
guest retry or blocks a vCPU until MO2 is back.

I could not find the case where the device itself asks the host for
service while the guest runs. An SR-IOV virtual function is the example
I have in mind, and mlx5 is where we have seen it.

We pass ConnectX-7 InfiniBand VFs to guests with vfio-pci. The RDMA data
path of such a VF needs nothing from the host, which fits the LC model
well. The RDMA control path is different. When a guest creates a queue
pair or a completion queue, or registers a memory region, the guest's
mlx5 driver sends CREATE_QP, CREATE_CQ or CREATE_MKEY on the VF's own
command queue. The VMM does not trap any of this. Because the on-chip
SRAM is very small, the firmware then needs somewhere to store the new
context, and it stores it in host memory. When the pages it already
holds run low, it raises a PAGE_REQUEST event on the PF's event queue
that names the VF's function id and a page count. The PF driver in the
host answers by allocating those pages from host memory and giving them
to the firmware.

This is the steady path for a running guest and not something that only
happens when the VF is enabled. We have traced it from guest verbs down
to the host page allocations, and on our hosts the firmware pages held
for VFs grow with the RDMA objects the guests create. A large memory
registration alone can ask for many thousands of pages.

During the Management Gap the PF has no driver. MO1 has started kexec
and MO2 has not probed the PF yet, and the LC cannot stand in because
it has no PCI subsystem and is not on the owner chain. So a guest that
registers memory or opens a connection in that window causes a page
request that nobody answers. The mechanisms in Section 4.5 do not seem
to apply either, because the request never passes through the VMM. It
goes from the guest driver to the firmware and from the firmware to
the PF.

> MO1 keeps only its housekeeping CPU(s) and executes kexec into MO2 while
> LC1..LCn keep running their VMs. MO2 boots as it would boot normally
> during live update, skips preserved pCPUs in smp_init(), initializes
> host devices, and adopts the preserved PCI/VFIO/IOMMU/IRTE state without
> resetting active pass-through devices. The duration of this phase does
> not affect guest execution; it only bounds how long the control-plane
> limits of Section 4.5 apply.

For a VF this is where I am unsure. The guest's mlx5 driver is waiting
on a firmware command that cannot complete until the PF driver gives
pages, so the length of the gap does reach the guest, through the
command timeout in the guest driver. I do not know what the firmware
does with a page request that stays unanswered, and that may be a
question for the mlx5 maintainers.

1. Is a device initiated request to a host PF driver meant to be a
   fourth case in Section 4.5? If so, is the expectation that the
   device holds the request and MO2's PF driver picks it up after it
   adopts the PF ?

2. Does the design expect the PF driver to prepare before MO1 starts
   kexec, for example by giving the firmware enough pages for its VFs
   ahead of time, and would that be a new step for PF drivers in the
   freeze path ?

3. Is there a bound on the Management Gap that a PF driver or a guest
   VF driver can rely on?

4. Or is the expectation that an RDMA guest gets the PF itself, so the
   guest's own driver gives the firmware its pages and nothing is
   needed from a host driver during the gap ? That would take the PF
   away from the host, and we use the PF today to limit the firmware
   pages each VF can consume.

>  | T3.7 | VFIO live-device preservation and BAR dma-buf preservation     |
>  |      |   Keep bus mastering and DMA active without reset at freeze;   |
>  |      |   preserve PCI config state, resizable BARs, SR-IOV PF/VF and  |
>  |      |   iommufd domains (ATS, PASID); VFIO BAR dma-buf handler for   |
>  |      |   P2P and LC exposure                                          |

I read this, and item 5 of David's PCI roadmap [1], as preserving the
PF's SR-IOV configuration from MO1 to MO2 so the VFs are not torn down.
The November 30 notes [2] also mention NVIDIA looking at live update in
mlx5_core. All of that is about carrying state across the kexec. My
question is about the time in between, which a plain live update does
not have to think about because the guest is paused for it.

For us this decides whether the caretaker can run RDMA guests through
the gap or whether those VMs have to stay paused.

Thanks,
Saravanan D.

[1] https://lore.kernel.org/all/20261001232133.560284-1-dmatlack@google.com/
[2] https://lore.kernel.org/all/20261211040528.193294-1-tatashin@kernel.org/
