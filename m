Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797889554;
	b=NRNAHl9YyhrPVvOUwAP645NEeKAnP9CQLBencBI3i+FQX/zDyb5EcCCvdwmZwautXtAq
	 8GECuFbhFqL6V+/XTNC7FO0q91uFHaoXnG7sb81mZ2o/iUIGAdEh2Dc21QOb0Fx3IwvFm
	 R7rvjV2GFmzObpUlt5WKJFelUe1we4p7kVY36aHwplZCB6SZoKn1D3M5cilWJERMyPAAK
	 6Q9H4ugFJ2me2LL5DKmQj7MrmwIsAVR3Qc9hGWCzHtDjgPTlBdnFDKJFukdAvshSaz51C
	 wIRLR7x4H0k4zjnXvmrRGQACM05WJRZ0AfkJ8OorZLrzZ8FlcUu0/fKYQUTm0FNTarA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yNrn6bwrW3PNt+y4k2xlFPDsEb87ceqBfMDxxQdvWXo=;
	b=EHvhI2uE4ba8dz40gKIEFzRvJyLtl1LIv9AhRq3pX3gfnB8rrqBb06nLv2kTlja6y+je
	 AOycBXpuNJaez5CQw5XoEXA3Xh6XmnbfEzk59F08GT9xx/Wybh+xIHMbnLMP6l3jyivlC
	 qTOvcUQLz9FmUmXhi3w34c9kFL/8r0imN0ARou5yfhY4r65XZhukYpsfFQYf6akpXjxJF
	 tlrBbwLRj0fxEya1l2Bq+V8Rm2LztvQGl1VlUy/BZGBme5MGfYJ2TIGxodJC1UpC5Uwb1
	 xK7ymANu5WmacKA3QjZQymyfjXtRON6Uk6aDOlgSiyJ1/FhYXpl6Dii9Wfxdd/HBA1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8B0R0YC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFDA606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 21:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8B0R0YC
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c57aa60091so62280e87.2
        for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 13:45:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797889552; cv=none;
        d=google.com; s=arc-20260327;
        b=L8giyHAgDsjsdAb8ljDVwig9NWOl396LVApssl70IDgoR97tJTN/M/JkQLgo8xnh2s
         NmsnJE6WwqOBOJSnwiPDixXuu36yeIW0kVRPTq6em44Ywn4gPk/Rk2LJHcE/MoqIOARY
         CGJA3JIiE07UqEaeeCLx0j+0rJ/q9MHkuHEBT/X/v9KRxdxwz8RfEBLEY8iPuEm73ZKM
         BnhyCspTkhlzn4iu8D6FjOx8BfvOU30U2T4wDEz37R9N8g5Xef+lje7qu9bDtRlgEKu4
         NGAfaUKx1eW63WrRIhd/kx+d/JknpcaX+E4RjyG1NY1Zjd+FrQypmbMc5GNeRBLxXUdo
         7MmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yNrn6bwrW3PNt+y4k2xlFPDsEb87ceqBfMDxxQdvWXo=;
        fh=R3krWa3nir26ARZbpJoGPzseEcQbUzzbd7obgU38GAY=;
        b=L+mRJdxHYReD4O2rAZRLkvM5i7XtYoydufw/2aacGxPfKR7JWZARCpWwb9ZD4WD1xm
         j5dJzmZW+iwqddaMkQXM6Y10//z6Q+WQazN5Hou4Zx1ED1JIDGgF0Uxev72XqRhnU090
         Mt5nSMqW5VYfFCyle/1OLfbHa94p8YRWGMisSBihE6x9nuXDe7M9HDaqFfPcfGdd7z02
         Vxms1mEq4X5hXx+6mfd57FT/4AySTMVArsGdN9pVKoxWL2g8w2OCOkjY3g+L2huFC3RW
         rhgyq1d5YwESg7s8yhiEYl3r9VeOGgqwXkl65KKZSXbiTuL9TkLZqiht1X5BFdf8bNR8
         PX1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889552; x=1798494352; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yNrn6bwrW3PNt+y4k2xlFPDsEb87ceqBfMDxxQdvWXo=;
        b=A8B0R0YCop3g5XDuJ4oGIbxWr+kRUTiFcpJb8Hr+ZJm8pJ6xSEHW21lcsfMGhhLA6P
         8yjD6gWCVYE74NhYVqJKQX+2JWCDfoE0n69ddK6Y7x3jILRjs5dy/rpJF9+3QKyzEi2u
         x+XapNbqRvxW0IcXsQZUzko8gie1X7j/RZNnlBDTRFqv4wsZGmGbYB73Bo51qvnuFABV
         0yW2kvnKfkhqJeGi38pWCbbsZKAv1yfQfQCutwtNZR3xnaAnzII8ZwWnxOBqfpxpJ+Li
         NpWiRru7F1ko9xZR7iWyk1dsjtjIw2pqEuJaVGPCX4zunC7MmbC1dWBji/Xw3bkO9jry
         2Q5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889552; x=1798494352;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yNrn6bwrW3PNt+y4k2xlFPDsEb87ceqBfMDxxQdvWXo=;
        b=Az4kovMUQHr5fs9EfT5YfOHkqDUny6ZjwaB2zU6h1max/NEwMGU+aLw1/ERzLHPDaY
         ghAUIMg+4Zkv0YJgfdBupZ+TGDfYTL0KQo94S1ey3e8dZrJ32+GQderscRyyvtYMw521
         UHhw3YRV4aNCHgf/jOx+c4MIP+OlZc3GsJ5XZOQ/ARO4mvbh3z+SoA/thgmK2KA+ybxy
         K82vEWl8tm7ClSeH0Sbrcr/rgdClNe53TMcoWaVc5vDhnPP/HE9DKXCUSRfpmnrcmZu9
         2zUP2ZoVcezMUVvJAEvdC58KZL3yid2tfIJfZ5Yg6UHM+YtEQE/8u/rhnnT6uFvw3KRi
         t3Xw==
X-Forwarded-Encrypted: i=1; AL+hErEhlv5Sd8d9Y6vDjtzf3A4C+LVMdc7AIJ5VlVT/YBQBQj1oXdclyMWDcTAYWVHRfadGFLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx6inVMa88iBZyL99wLTFU48E+PBcYbKKdWl98T+wksv0Nbq1k
	GIRmHGj82p3dASgxHSCVtAqA+D6KbyecQ3A+ad/516Ce066KO+LO1BsiYffyiCWWDVe+dEGS9cl
	IPaceBEf+JZSXsCxBXVm+RZhkdjorfn8=
X-Gm-Gg: AZFdTZfIrn92AXoU57bNIKjoJrV6kIVUYwjYXnpP41b1m3Z2GJl0zItQX0HjwVAbtkW
	UJ19N0OiC2GcrIzajmE3jkOHKFS4fro9fGPiv0MQmyaE7e5ekqUsjt9jeIQB/UlvvzJ7/eHZIY3
	zg+LTXrDE7HUS6jalX2KOF6xji7x0k9vKWua1zWdOFr6Y92O+c70/f3k0+GhwHs0+twtuCbYYpv
	vaglCH38VCvzguroctUBo+EenmRg7kl4k9haHdKmcxQFNdws/CzeAuxxViVp/zB6UY4xdLlnks8
	4w+i8xA40nuySOf7pTQBhvDSSkXlnpB/3LwRJFXrlF42ZYB0tCDMQhde7qEDpAc/hnbQnmRPhZu
	NTpQ5j/++6lHo4D5cUDctLoyN5NoWvKY7zH5DBWKObKzt8s7Isl/cR0uNHB8gh3Y0Qt9TEX3RYe
	d8F4F/EVy8NhGaUg20uDxdXJ9i7LPfrGCwnGU=
X-Received: by 2002:a05:6512:33ca:b0:5c1:5d1b:9142 with SMTP id
 2adb3069b0e04-5c580a0e824mr2067016e87.13.1797889551865; Mon, 21 Dec 2026
 13:45:51 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CANY+HFcgEaF6dioxZ+77PkKxysj2sNh2bD8pS+R4_2aPA7HmXA@mail.gmail.com>
 <20261221110418-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261221110418-mutt-send-email-mst@kernel.org>
From: James Widner <jameswidner2@gmail.com>
Date: Mon, 21 Dec 2026 16:45:40 -0500
X-Gm-Features: Aa3M54pktDbWrFNxy5pF_jbxt_CwG6imtlEPE1loREsbWIe-9TLQej7QcnzHvdg
Message-ID: <CANY+HFdmfo5to74t3LHSbAaoDJXDp9Jr=WzLJUiiVKVSscajxA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] virtio: validate admin results and clear migration buffers
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Yishai Hadas <yishaih@nvidia.com>, Alex Williamson <alex@shazbot.org>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please drop this series. I went back over the test. The data return
depended on a modified device reporting bytes it had not written and
on forced page reuse. I have not reproduced it with an unmodified
device.
