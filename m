Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576945;
	b=eZ6bGSCrrYa/I8SiKdij0VkWNoF2uUMHc677IpOsPDBfLW/o+33Pxtq9zNa938HNrXZ6
	 DWqZanKDdQD0gtbIOIOg7jlCAySr2U7DGLpskQvI6J+xqVAx+K4n/n5IZvy5sMxHdj4Lm
	 8Ep6DbLpbJAgxV8EPigDD4CaaGPOo6bqPZBD1JnaJT84dPHXHkngR0o/c0545WKp0NDA6
	 aZ3i5P0XeEqIQ7jtQRkUvrLDmQELBEA1hpEVlVKgFF9kYOZm58ZQkOKe5dbNQOmeCcRNk
	 ueQAJzmgRb954xAzWYXckznIruCsbXiXpS5w1OroRkQaSOowZtyE+2k0t0euh3byVfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576945;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
	b=0gGR5pVUj+XE8ZXHlAmpqwfkBeBpFtVXkzlCYOqiIL8JjpCJ7STHhCnQEf6ojhDx8X47
	 ySefcru+9PxSFbQ323JnexTQGksxK6T7T9di2+4WphCNk4vJKzrdx4An+uZlAa2uRs1Sv
	 kaYKRvYbgi23+/5zUxuP1K1YS9iavqsMfMjJLMObbvnz5zcE0j4f4B2PrE186ScZwyc0F
	 gaZMerJFV9OPRFT1SsG/wC2kxaDvE07iLee89iJBqk833fTZqDqswoOCz91HAulGQlj6r
	 s8gv/Sa8YuZb7YDXxUnr+JUGeI01gjqLbDTx1bwfFniSmDuQ6615Y+fJ2XQWwsTaRGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063FE606A31F
	for <kvm@vger.kernel.org>; Sun,  6 Dec 2026 17:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 063FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7a6e560f580so1787711137.1
        for <kvm@vger.kernel.org>; Sun, 06 Dec 2026 09:09:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576944; x=1797181744;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
        b=Vto/qAp7TYMpqEegeVmX1+b6tSq7gMzZMS3s1Ihdl4og+KGsoKjgOZjtUb+4dM8SXt
         Y87A3JGTDz8KJRQ/2zyqEJ/JxNFx6HF8YoGSZQJfNd1qWCTuVBalh81V4/pma8AyHVbs
         usFR4PBK66mQuK/NtiKTHsPSTFSi/Kq7/0TXJLnFCoPr8SKRNFWvkid++XHPvnnkT6vA
         3rliu+ycAKZ6IeyqGzV1umUXWbDLRiFZNrVF9Kr+7t3OIWk+UVzpjLUTUa6WQvaaJP4l
         fargE4MTfBN1AabjZmDIWUWxFJSDhvXMQllM9cBg5HVNbM4909dDqqChF08BPQaC2Vnf
         FBIQ==
X-Forwarded-Encrypted: i=1; AL+hErHxmMAUd808JNbwuD/6rLnadxPjWL2TMIPT0sUO0CeCXKZ7dNQD/UI7ktZsYnNaC3Pmy80=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbwF/Z8Fo7ZhsdcNw66hP7/T33C7FuF4EFjQLP4gjwgUZ/jlYL
	hi7SqVXTxXN4b07jcajBs/LXL1/emznrYP5mN9bJtFcnPr2HFTZtoiJArnfA48tK
X-Gm-Gg: AZFdTZeu8IZC8GqMaxbRat6oahFDQ8oQLyNFFyxwKRdlBqNpOw4FsZlrfosFms/on0c
	CagXILIiZBK5qzQ8UfrekNHaZ7gsdVXoPDW7mrOSXG2xzUl6ZuGOJpY4TboJ+Gstbeq/K6/M7hr
	wIanhj5tYDH/gx6S5fx9DNyMof/yU9aOQuw4UAk/w3X0c8pJhtgsVQ9QaqGMbyla0CFUD6RHJeD
	m9NyrA7tGv1P0u18Yxq1uTFwT+DUY5DOpZ0DroHSwWf2ViKKD+pf1joUUAhjT3I7rwvXzljO6up
	YloyNYiGXW7Bu91h+qCmVQ+tHI42TVaP1TViOxJboA1qcwddGVhAxSC4Va/tvbqpU1cXuyoqa1Z
	xOw11RNbKY3gD8CteJRE7MPeCQRFD6JZr3DaaeL+lvSdXsw8unNNvaq7h72XGhhFCluPadAbbYm
	uIdyiHpHWgwTORGmMadLCZS64xUuH4JLB047YsOtILTWxAicIq3ZGAodPLBwIQX0S8ubErBJUts
	C5T1gcTxQfRqXinKlK+RqFjZK3qXHvzyA/VYZyu6+KqYx5uLjqa0Wh1LEQfskoRawbCIzvYr/lR
	HFTq3KbcPzKUcQuTOiSzgNofthNdOuNnjuBUij8HaRj6RV9jQEtfzuJlBIKs2+3l4o9ZXf6waxx
	Gff19N8K4V0Y=
X-Received: by 2002:a67:e711:0:b0:7c3:39a3:f65c with SMTP id ada2fe7eead31-7daec557453mr7707860137.1.1796576943892;
        Sun, 06 Dec 2026 09:09:03 -0800 (PST)
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com. [209.85.222.43])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae98161a0sm4431469137.11.2026.12.06.09.09.03
        for <kvm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 09:09:03 -0800 (PST)
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-990703f817fso1395039241.1
        for <kvm@vger.kernel.org>; Sun, 06 Dec 2026 09:09:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH8yZK0vzlIMwcve0L9OcLT5a6vAsBElWUDBjpsSErEP8Wg220tMgqrn16JQ4mvlltNqpY=@vger.kernel.org
X-Received: by 2002:a05:6122:179c:b0:5ea:c722:b3a with SMTP id
 71dfb90a1353d-5f01cfa71e6mr7880764e0c.7.1796576596615; Sun, 06 Dec 2026
 09:03:16 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
 <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
In-Reply-To: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 18:03:04 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
X-Gm-Features: Aa3M54okaRYTOYzVCrKLcRHtLjgZ1WFjwdlwXxYT1fu5-sIdY3J6jFlBUyf-FSA
Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
Subject: Re: [PATCH RFC 02/16] dma-shared-buf: Add struct dma_shared_buf
To: Alistair Popple <apopple@nvidia.com>
Cc: Karol Wachowski <karol.wachowski@linux.intel.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rodrigo Vivi <rodrigo.vivi@intel.com>, Matthew Brost <matthew.brost@intel.com>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Alex Williamson <alex@shazbot.org>, 
	Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, dri-devel@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, 
	Alexey Kardashevskiy <aik@amd.com>, Mina Almasry <almasrymina@google.com>, 
	Baolu Lu <baolu.lu@linux.intel.com>, chaitanyak@nvidia.com, 
	Dongwon Kim <dongwon.kim@intel.com>, Felix Kuehling <felix.kuehling@amd.com>, jhubbard@nvidia.com, 
	Karl Mehltretter <kmehltretter@gmail.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com
Content-Type: text/plain; charset="UTF-8"

Hi Alistair,

On Tue, 1 Dec 2026 at 08:08, Alistair Popple <apopple@nvidia.com> wrote:
> Currently the sg_table is used by dma-buf exporters to describe the
> range of physical addresses to map to the DMA API. This is then passed
> directly back to importers.
>
> This is problematic for a number of reasons. It exposes exporter side
> information to importers and doesn't have the capability to describe
> memory that isn't backed by struct page which is what MMIO such as PCI
> BAR needs.
>
> Add the dma-shared-buf as a library to handle this. A new type to
> replace the exporter's sg_table, struct dma_shared_buf, is added
> to describe a range of physical regions for mapping by the library.
> dma_shared_buf_map() can then be used to map this for a particular
> device.
>
> The mapping function handles either direct P2P mappings using the PCI
> peer-to-peer core if a p2pdma provider is listed, or system memory
> otherwise. This allows dma-buf exporters to use common logic to
> create mappings instead of open-coding it which is hard to get right,
> especially for P2P cases with complex routing and IOMMU requirements.
>
> This is kept in a file of its own as none of it depends on a DMA-buf and
> it could be a library elsewhere.
>
> Signed-off-by: Alistair Popple <apopple@nvidia.com>

Thanks for your patch!

> +/**
> + * struct dma_addr_list - Memory as a list of ranges of a device's DMA address
> + *                        space
> + * @size: Sum of the range lengths
> + * @nr_ranges: Number of entries in @ranges
> + * @priv: For the owner of the list, which is whoever called
> + *        dma_shared_buf_map() or built the list itself
> + * @state: IOVA state when the list was linked into a single IOVA
> + * @attrs: The DMA attributes the list was mapped with
> + * @bus_addr: True when @ranges are PCI bus addresses, which needed no mapping
> + * @ranges: The DMA addresses covering the memory in order. For a mapped
> + *          dma_shared_buf that is one entry per range of it, or a single
> + *          entry when it was linked into one IOVA.
> + *
> + * Returned by dma_shared_buf_map() and released by dma_shared_buf_unmap(),
> + * which is all @state, @attrs and @bus_addr are for. Anyone the owner hands
> + * the list to reads @size, @nr_ranges and @ranges and nothing else.
> + */
> +struct dma_addr_list {
> +       size_t size;
> +       unsigned int nr_ranges;
> +       void *priv;
> +       struct dma_iova_state state;
> +       unsigned long attrs;
> +       bool bus_addr;
> +       struct dma_addr_range ranges[] __counted_by(nr_ranges);
> +};

Please keep nr_ranges and bus_addr together, to reduce holes.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
