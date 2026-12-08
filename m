Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796750407;
	b=LO+sMmdS3ELvmpNFQco2j43AILctBi9d9zKjb0yDmEiPP36yCN2wuZFkQcKgXLHGqldG
	 9yS2TiPs8dHua+oRJLmFaBC3vY0eKmu4/xfzHRTdneXJulXsunFqbMtGw/RFYFywhQ7hA
	 oZExLDY3HCuFru5SuFGBWqZX9JxZYZ9J7M8q4GdZeh1RwQ1KZ7JkI1WnyhtpU6q1j3/il
	 miphNBC7wdhAl+xJEs0mZP8CsOh5DLkb+rOE45OXT4UyYifuI6X47euEGnvAtJHN3FdAe
	 lnErMNZ9XOAH8jQObTH4MCw9A+QTMB719ntPrFAdcLwwBJzk3JQiqxCtSseJPgBRc9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750407;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=PnvA/rciFJQ1xPGK0cTLbbObjm/95lplAakG/1TtrCs=;
	b=fdOWLsx/nl8U2nhmqfACUkfXBT70fEH6esQtxeeZ1h52Skfsim1r93J/q8u0V5AKWPuj
	 R7H7dPyfxVv7y4iDV7mnmOi8dq9pLhT6Y4pt5w69wpF0FFABLpoIzpxW670GWbNEtXV1D
	 bKGgTM1TOb0xQHZ7LruUeFhGn8Isuwd/+LGZAyiYoxlxll9D+vMX09pPvmP4WD4tGF5G5
	 B5+7zA/i1iQ1iHgeHfz6WtDhRGoTxX5a4Z27ph/9PtP01hBH9hC/2INPT0pF31he+ud3T
	 G5WiyiRHbIfOKVgBxPn+DyLPnEMkeFt5597uOXGXzoYAsF5ELKqQgOufaIRLObwVD8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Mm94Pd7Z;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF1D606A32F
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 17:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF1D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Mm94Pd7Z
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Ejxoi520305
	for <kvm@vger.kernel.org>; Tue, 8 Dec 2026 09:20:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=PnvA/rciFJQ1xPGK0cTLbbObjm/95lplAakG/
	1TtrCs=; b=Mm94Pd7ZVnTuVLyev1jS9z3JRZNsxYwYLdQS/Ze+a148daQUlz/kb
	CeddURwLPOJC5E6Fu3dpHhkb2llGZ2chWTqWOBioscryCQMF7TycentlGc/iQAU/
	T0f8nKR8lqqCnY2mOsVZ83zKueAR4H8KCx9Uf+C5VW5Of8ZFGvSg+puTYpof3kDM
	UEFdL0KsBP5I6s9gYzmhr1cIhHr6xAZAfuuDWSGXH1ry1z7Qif3EXvtXzBmW6u9s
	XHJgJEkNZ8zAYrMOyQgK5EDHnWwY3h8EhYXFjljHCr8Kjtp7tSX4fia7Dmvlcb63
	JbIF9K13ydjeIhm1KzDBXm//5DXCUwzXQ==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jej981t2s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 09:20:06 -0800 (PST)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8520e83f715so95626a34.2
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 09:20:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796750405; cv=none;
        d=google.com; s=arc-20260327;
        b=KvN1Dy/KbHhbiDCOx1+rQjAvS/RfRvd6iyIwtgaCiDlAqTqtxQPJI5LyluPhfuDFyj
         65KjwouIrpAFzPZaZtIb857aWAl/WrS76OxfgOFoWRCDpAVRliNwtZwYmcQc/7ivLGHf
         C4cp10qY3XQS6uwq1ZRhTXUXT+ZRYIKTqx1RPb2XXZraQ9SVmjQEwj2HQUezG2MqIbLD
         fmm3oYB+qTdJIbSFnxbTNmgRB9u4jap56OE0hmtWdWWcTTIF/k0rslW9t8CMXw0fWEeR
         6ObMTMfJUvIcyDrEf+V/bSeHfN4rweBxcXQKzUeFzDHC9Ax71E05KavuqdLPrc/XwWvP
         j1fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=rIPttiCTrdJtSWJKJOHlTMKtc4zjxyxNpEUH7/PFn88=;
        fh=mlBv+EFPA3DsTIg3xQeK9fl3nFKa2Y2nG0EebgxQNyM=;
        b=ZnxkCP8NW7vMliB6u/DBODaROzsZWVctGxaGv2xvn0WEpF+xQPzOmaPQ2gt3ECaDy4
         9LnxuQcL7KqhyfDSdEbzOrAHQU9VZVS8yqjiutM8IIIf7NL/DX4DvqwMoNKug959w161
         X8Xrl9VLkz0xNu1iPk24skRguGYLORHcAV52KDj52ntamrUVNd0roDzCCWsvvhF1Eq6i
         7wpL3iCShdm1aLG4sqjTDUy+5UJ5kIZEGRb+3Ww80nfLz97U77SurNu7p1yhnJfiWISQ
         TAnPSFye0EhfCALcDO1RM08ynOc4piBBCt/76tiYeO5/0XMiBlNn4uVND6Dz8Ik3Dlzo
         X0hQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750405; x=1797355205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIPttiCTrdJtSWJKJOHlTMKtc4zjxyxNpEUH7/PFn88=;
        b=iHgzxjXHekiwKSBIxhKmfLcitrPrQDt1T9Bj3cnlhqqEz11++d06El3Gl51H2OJlwt
         ZNJfcgDC+U6VJDHRXttexNODbTbiHEfINXTtXMJbIYqoKEprDH7hh82RpFqCl2YrTbYN
         4LUZbhD46T3ii+XXdDC97DZMiPs/b8JJe9q8gwfGwYJR06XWDuB5Nevd8gzKow1V7MDY
         OzPfNKilkA2OrA8rx3z7VlquGwBwgyd49Bd16dfRslTxuLN88MBmKNxBpJLS1y7LJvrz
         Cvtjagtd+qy/ZhlQsjQYt2CypWiTO+VdgibPZZvpS2E/RoCqhAxe5drJ3AKARyPgr7qF
         M4YA==
X-Forwarded-Encrypted: i=1; AL+hErEWVpwOhWPwbNEC+ad6ZldEoc5i3Rx6cy/vVZamjktYHHwFoTLOoXdTBZXMplX6xTfKCcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IjhBBS/twRfJFRSHzvRmP3mzRDfqR0U47q6puYzb904L3THwr
	dK7csYh7kff2H675zSJYpL7AOCaSoJfDaJx5xOI+e9/NONgG3TaX3LSl4Snm+XAZOqwHXkdSo+T
	cYRwwW1iuWiDNSM1IdyGs/68R2E1lbnYwsSdMkbAwkdNyYzuEsV9yWFAj51QRv9qz+zSCW1hcJ5
	T3eqXtszobLbNfMaSLp5l/1VGTOBk=
X-Gm-Gg: AZFdTZdF+P6Whd1oVbaYTc3WwVZcpgOHgxTJdUHBhnNYZTRGfkL6GIUVvq9o+STIuZ7
	rIR6X9yPkAw+gAm2AuNpOdYNp61Q+mvA9xLvkWnUHa18rz/ZTx6g5t8NY9VHjTuIFFpu31QkzAh
	nOjAqiTErZEl7hL5dfetelFbOlI94tnWUSM1/8/25t6QrRpxitG0XHLPuGM/Y=
X-Received: by 2002:a05:6830:4407:b0:862:c685:849a with SMTP id 46e09a7af769-8643bed59a1mr52852a34.0.1796750405141;
        Tue, 08 Dec 2026 09:20:05 -0800 (PST)
X-Received: by 2002:a05:6830:4407:b0:862:c685:849a with SMTP id
 46e09a7af769-8643bed59a1mr52828a34.0.1796750404581; Tue, 08 Dec 2026 09:20:04
 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260731211601.3033906-1-zhipingz@meta.com> <20260731211601.3033906-6-zhipingz@meta.com>
 <f4ff7ced-63b6-42e6-8e01-9f01d2e59843@huawei.com> <CAH3zFs24esHCGA=wPrkiH8oKQCv7SnOwcBbkMxrOEvOVtwstYg@mail.gmail.com>
 <20260924233058.GA163130@ziepe.ca> <CAH3zFs2rhg6-b-pVDps1V8LsM4Dn48t4J4LFVyKOZtT4axdY=Q@mail.gmail.com>
 <20260928172939.GK163130@ziepe.ca> <CAH3zFs1mCujYjB=5ywo+huAjPJZQoe9u7NM4evNRYr5_ZQbcXQ@mail.gmail.com>
 <20260930121349.GD3401365@unreal> <CAH3zFs0-5yZzquCAS+RA=jerok3fikWs+hJMnp_91D37ccFtUw@mail.gmail.com>
In-Reply-To: <CAH3zFs0-5yZzquCAS+RA=jerok3fikWs+hJMnp_91D37ccFtUw@mail.gmail.com>
From: Zhiping Zhang <zhipingz@meta.com>
Date: Tue, 8 Dec 2026 09:19:53 -0800
X-Gm-Features: Aa3M54oZ8y4UBkcvoqGkgChUA5yCQbOcJSG-d8UBIzGPQ6T4TwsCwtdU5NF5hrY
Message-ID: <CAH3zFs23ZR4_1DMkzZYDpdTgehG8JKNrPV2uNgBECR7yq=DhbA@mail.gmail.com>
Subject: Re: [PATCH v13 5/5] RDMA/mlx5: get tph for p2p access when
 registering dma-buf mr
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, fengchengwen <fengchengwen@huawei.com>,
        Michael Guralnik <michaelgur@nvidia.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Christian Konig <christian.koenig@amd.com>,
        Alex Williamson <alex@shazbot.org>,
        Bjorn Helgaas <bhelgaas@google.com>, kvm@vger.kernel.org,
        linux-rdma@vger.kernel.org, linux-pci@vger.kernel.org,
        dri-devel@lists.freedesktop.org, Alistair Popple <apopple@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX87fhShzXGH8p
 AMXwVsHgFkysXSC3gHkw8QkI30sfkhwM6NhVRlQZhMpw57ed5Daixzb/jZNPMzHz6Yts03EYimi
 f7gylr0gujZaXJ9AJ+1xP84+BXKCqfs=
X-Proofpoint-ORIG-GUID: 9lMixQto_unvywdRtiTpQOgPHsYIhQY3
X-Proofpoint-GUID: 9lMixQto_unvywdRtiTpQOgPHsYIhQY3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX20ipy17eO6UC
 pxmez2ilDM7GlqXrp5M/b8z52acsxgzlkiRf3a7P8Y4NyrGVZRJBRsWciysIOJPCnnoOzPfknUE
 oO3uTON0DrvNUREkF6wnC186Vqv6iddbaZxCaeXtovIL/cUdYSU5hgk2TJB//CUb0gXnbbf3BWz
 5Ey0bzYY2AAtr75+E8amypqmI+fkbSKCqBnkFKMfvGIAGfOTnTQzE0lqOEF8kwFHcNgZXZoV8VL
 p13ouO4+p9N03rbaWo7CuF45eod8k+/sQ47upCPKPqzUDcvS1xSC9AwcXOzCEGjNc0mUGYL6yYB
 lxb3znGAaLZtGFp+TvFGwj8848HGZF4fStVoMvrOiJ5YB2SU9HmGieHhENSMCazqjftGlBUXnIK
 5d2693CzTPqvdazdR8RUt8fqlAMUe1m+5FpuZuZSjMXRQXDu8xlNx+tW94Cl6n5SP0xAEUMS6jm
 C1hkf0cphZDlJBDFCYQ==
X-Authority-Analysis: v=2.4 cv=fZo4WEQF c=1 sm=1 tr=0 ts=6b183c46 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=Ikd4Dj_1AAAA:8 a=VabnemYjAAAA:8 a=9jRdOu3wAAAA:8
 a=Dtomo983SWIi2ZQXzWIA:9 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
 a=gKebqoRLp9LExxC7YDUY:22 a=ZE6KLimJVUuLrTuGpvhn:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01

A quick update: I=E2=80=99ve implemented and locally tested a v14 prototype
that moves TPH selection to map time and checks the actual mapping=E2=80=99s
direct-P2P eligibility. I=E2=80=99m following Alistair=E2=80=99s latest RFC=
 before
finalizing the integration:
https://lore.kernel.org/dri-devel/20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0=
-b672717c7fc9@nvidia.com/

The mapping interface is still evolving, so I=E2=80=99m holding off posting
v14 until I can adapt and retest it.

Thanks,
Zhiping

On Mon, Oct 5, 2026 at 2:33=E2=80=AFPM Zhiping Zhang <zhipingz@meta.com> wr=
ote:
>
> Hi Leon,
>
> Sure, I'm happy to explain the TPH side. I see you've set the dma-buf
> patches aside for now, so I'll just put the requirement on record
> rather than ask for a particular API.
>
> On the mlx5 ODP path the mkey must exist before the first dma-buf
> mapping, and its ST index and PH are fixed at creation. It's the same
> ordering problem you have with ATS. At that point mlx5 needs the ST/PH
> tuple and an answer to Jason's question, whether its traffic to the
> buffer is routed directly (PCI_P2PDMA_MAP_BUS_ADDR) rather than
> through the host bridge. What mlx5 needs there is the answer, not the
> exporter's p2pdma_provider. Wherever the route gets computed is fine,
> as long as the result comes back for mlx5's own attachment.
>
> In my earlier reply to Jason I said a later attach doesn't change an
> existing importer's route. Christian pointed out in the patch 16
> thread that it can, because the exporter only commits the access path
> when the mapping is created. I was wrong there. The mlx5 patch
> re-queries the ST/PH under dmabuf->resv after each
> ib_umem_dmabuf_map_pages() and fails the fault if it changed; with
> vfio-pci the tuple only changes if the device owner sets a new one.
> The route check belongs in the same two places, which I think is close
> to what Thomas suggested.
>
> Alistair, adding you for visibility since you're picking up the
> mapping-type work after LPC. mlx5 TPH would be the second user of
> whatever lands there. I'm happy to help: I can implement the TPH side
> on top of it and test on a CX-8 and a peer endpoint behind a PCIe
> switch, including analyzer captures of the TLPs, or I can take on a
> piece of the work if that's useful.
>
> Thanks,
> Zhiping
>
> On Wed, Sep 30, 2026 at 5:13=E2=80=AFAM Leon Romanovsky <leon@kernel.org>=
 wrote:
> >
> > > >
> > On Mon, Sep 28, 2026 at 02:47:46PM -0700, Zhiping Zhang wrote:
> > > On Mon, Sep 28, 2026 at 10:30=E2=80=AFAM Jason Gunthorpe <jgg@ziepe.c=
a> wrote:
> > > >
> > > > >
> > > > On Thu, Sep 24, 2026 at 11:17:57PM -0700, Zhiping Zhang wrote:
> > > > > On Thu, Sep 24, 2026 at 4:31=E2=80=AFPM Jason Gunthorpe <jgg@ziep=
e.ca> wrote:
> > > > > >
> > > > > > >
> > > > > > On Wed, Sep 23, 2026 at 11:24:56PM -0700, Zhiping Zhang wrote:
> > > > > > > I don't think this belongs in the importer. Every in-tree dma=
-buf
> > > > > > > caller of pci_p2pdma_distance() is the exporter, in its .atta=
ch,
> > > > > > > clearing attach->peer2peer -- amdgpu_dma_buf.c, xe_dma_buf.c,
> > > > > > > habanalabs memory.c. There is no importer-side caller.
> > > > > >
> > > > > > Right, and they shouldn't be doing that, but it still has to be
> > > > > > checked that the st is going directly to the peer device not th=
e host
> > > > > > bridge. Not using the distance, but by the PCI_P2PDMA_MAP_BUS_A=
DDR
> > > > > > indication.
> > > > > >
> > > > > > I fear you will need some of Leon's series to make that happen.
> > > > > >
> > > > > > So probably the proposed change to dmabuf ops is far too simple.
> > > > > >
> > > > > > Jason
> > > > >
> > > > > Hi Jason,
> > > > >
> > > > > Thanks for the comments.
> > > > >
> > > > > Agreed -- the tag should not be handed out unless the routing is
> > > > > PCI_P2PDMA_MAP_BUS_ADDR. That can be enforced conservatively on 7=
.3
> > > > > with two changes. I can fold both into patch 4.
> > > > > ```
> > > > > In drivers/pci/p2pdma.c, make pci_p2pdma_map_type() callable from
> > > > > tristate VFIO_PCI_CORE:
> > > > >
> > > > >     EXPORT_SYMBOL_GPL(pci_p2pdma_map_type);
> > > >
> > > > No, that's been rejected several times already.
> > > >
> > > > > and in drivers/vfio/pci/vfio_pci_dmabuf.c,
> > > > > vfio_pci_dma_buf_get_pci_tph() gains:
> > > > >
> > > > >     struct dma_buf_attachment *attach;
> > > > >
> > > > >     if (list_empty(&dmabuf->attachments))
> > > > >         return -EOPNOTSUPP;
> > > > >
> > > > >     list_for_each_entry(attach, &dmabuf->attachments, node)
> > > > >         if (pci_p2pdma_map_type(priv->provider, attach->dev) !=3D
> > > > >             PCI_P2PDMA_MAP_BUS_ADDR)
> > > > >                 return -EOPNOTSUPP;
> > > > > ```
> > > >
> > > > Also no, this has to be done via PCI_P2PDMA_MAP_BUS_ADDR which also
> > > > enforces putting the determination in the right place in the code
> > > > flow..
> > > >
> > > > > Two properties are worth stating explicitly:
> > > >
> > > > Ah! AI!
> > > >
> > > > Jason
> > >
> > > Thanks Jason, I see what you meant by Leon's series now:
> > >   https://lore.kernel.org/all/20260928-fix-p2p-acs-v4-0-v8-0-404453b9=
c435@nvidia.com/
> > >
> > > Looking at v8, it seems patches 1-4 can stay functionally unchanged,
> > > while patch 5 uses dma_buf_p2pdma_map_type() on its own attachment for
> > > both the initial TPH query and revalidation. Is that what you expect?
> > >
> > > If so, would you prefer that I wait for Leon's series and rebase the
> > > whole stack on it, or split the series so patches 1-4 can land first
> > > and patch 5 follows after Leon's series?
> >
> > I would like you to join me there and explain to Christian why the
> > importer needs access to the exporter's internals.
> >
> > You are already second user for the same functionally.
> >
> > Thanks
> >
> > >
> > > Thanks,
> > > Zhiping
