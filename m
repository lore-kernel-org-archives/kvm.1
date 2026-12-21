Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797868374;
	b=p28gKzAVHNJ2H4IUcWjj/uUKGMHgfV6TtNiHfZ3RvmL2y0VLLRFnwFVCzIIFes9zKrWR
	 3GnLGsapgVA5I7+RRGcZ9p8gK25RxhmyY8hZ2Vw1adpP+sciFsAszG9EDdKlhAXGTFGk9
	 ACK971QlGyzMlm+hNkCWU2LYR1b9s4GnI9zTitnsUWYdNVQy6bUUZ4ShU1UarA9C+bgb0
	 YRZj92iJvjj1pMIlqJZYRI4x8xC6XIWl7NKddH89IreS2HMqA40VKPX3vnxJZ6KyfnfH2
	 JERX63HFPDRd+sfdE+2Hl2XPbgjqKqS2AB3jsGNKfqVhhA6Z5KWPZ0Y8m9wkcqMIj6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8WpJDgzr0sYA3hYLQH5j4zPUh53R5MbI9LKQrgURQU8=;
	b=0mD7ciUwEqxs0jLbQFJdYqk5yfSkGcfgZMkVnZDyx42KRR7Y0rlJT+NX4bsBmfKWBC0A
	 gK7La9SfE+XirX78PMttd9JQJ21EVs+Jhsc5k+vy14NT+JkAFjMJx/ybd8fC0A2yzf/92
	 eVD6gGo9YJrbW7GPC/d85IwmUcTmtN20+ECc8EhuEOxiWP+K+6WFmokSjyCaBMkOytJmZ
	 cF6bZqS2/rrwYXvj4y5qCG0w3quLjOw5XGb6ScIK3Ix6GnccIFZKHlz/x9lGBLMXEh9oz
	 vm2Yfx6FM9cbo7dt/helyQOfN+WY1esqqv3xMGV/NRCUHVyyoJHnU7ayjn5lWbMvoMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E153esWG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3936606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 15:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3936606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E153esWG
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so3040601e87.0
        for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:52:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797868372; cv=none;
        d=google.com; s=arc-20260327;
        b=Jk5d7EF4wW2h06Xxs3W005wN6SZcmjfj4tl6XYhrbbXl+O/GDuNB+wgs399lodE8zU
         O3RDJ0rTYIAagkfwgGdtAAgSvkPmxc9vidy2bawcd7CKGE+kARcuBtxTLWC5I4Uf68AD
         NkIkJN3L38N6EMZbcXABpAHKKQ3uXDc4nuVMdbHFfWnohWn9K7rpohacmmh5j3uYaMXX
         eP63GVLeCRlr2PtkhIDTdPX+/UtztATAWMMq3X6bYwA24a5Uvsqx345eafsbVy9ktbLS
         RYrB5HzfzgVnN2wYW1wlscM+5XnIEGtYuCo8u6J9MxGB+8YbMlM6D0LAIE8IVauqsMHJ
         obyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=8WpJDgzr0sYA3hYLQH5j4zPUh53R5MbI9LKQrgURQU8=;
        fh=G8pJ5FcolhXPT2PIbk+wBAxy8CK0cAxhvt1Nfp09pEQ=;
        b=Q4zBVvWVKF3ogZ+4PXxVNbvXNdgtFKIipEYb3zINgUD38Pv9Ici5CaEmtAM9+winIV
         xLH2TdinTd15y5r2ohNMHCz9f2cbVenr2SD7KV0E3I71rX4kzWdInqyZT0ruixUhm9vp
         IUDutsrTpg2pm8cNnxwuZymHZU3KBiWEL+mZ3Og8hq2M+aS/PuhLegAmZ9+khl3XjhxA
         iVDBrrfQZsI0Ad82trFbN3JnNUekrNyjTgBXr2Lpt5yh2X24wh5R1ZTcEiwhll25vYf0
         xVrgo36sgNptI4cJatiw0IeGCj7e3Fcq+AStRa6TIAdWOoR521z2e+rjUJD9XCqGzw+R
         el2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868372; x=1798473172; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8WpJDgzr0sYA3hYLQH5j4zPUh53R5MbI9LKQrgURQU8=;
        b=E153esWGMg+jIfZRuq5rDOvbVxnsrV4h8eW6wrczCGLc/BrvFjy+zbTAvRIhSq4mnA
         57IxrCzVIfHKqPQnKDKKd3DLsL0iu0HSiO6zRlsXoqcTiQvqfOweoAmbpToNcGGa4iL/
         JQpx5ViXDiJxQxk7I9rVCEQQsK+q3KcDDggRPYqCmzOvR4zl1lggVkJapVOZYXvY47tx
         qxkcDpcHsPIZupX/FH6P7G11gcBB6Qap9rxg6UlDmb/5WybvvCwlVJWdpVPVVtvS4veE
         bXrmR57+XWZSJXDtu+ogAsTVlrJZa+iBuG2xpfeTkYNReeS7auKIcR+tBmJ/my27EcUI
         ueJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868372; x=1798473172;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8WpJDgzr0sYA3hYLQH5j4zPUh53R5MbI9LKQrgURQU8=;
        b=iIf9ETvBKJg1KwApcX6YfWDLaX6iUE8Ofq6ZgOce1akR4Slov6hg3BCwRRNAAcrP3H
         lfVkWmBffVI9Cn9Xvc/HrQ1dnDA7rimp53H1xDdAvW3cxMvipvMItv9FlPjCMD1cb77i
         /CdgF8xggdDblDX3zrAdPORluPv8hiuEhvpJbPLVcT+wlg9J+fAWaFQH4So/UCmUScMH
         ZLNJuxkuizWK0WsepuNUYPD5h7oBom5/pVNEDEH1y5aJHrBSQYG8EaFmzXnex4p9Izto
         ah6XFzNlrIcNLdqwdq7oy6VshBqMl1AenjG7HqdtPT6fUi/USbdYcRksvi4SAHgWaH8Q
         S8BA==
X-Forwarded-Encrypted: i=1; AL+hErG8Y+vNi0zq528ybUG5VdY35hUKpNUJ9Yp/SL9yWZlc8qe8UrZTF3z00Wes5TZAp0rMqoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpe70oxwXtDf1QruDGumscTEvxcqUTXvUE8bSjyJCCOK7l4sNp
	S9vYTem+D34LlktoWKcY0vCFVB3CfgXSjRifQAA2YiHqYFx3hTjN1Nt7QF9eSCQSWaya64C15fF
	ducZOzt8EXhaz95wYyCiTx9G2GrQRY5o=
X-Gm-Gg: AZFdTZfIFGwgp2qpZVuadT6+b8PAVefVWI5DlVlXn/vktK0O5iZIsFkJiVdHo2P4Y4k
	WNo6V/fl3/DHfTyLd8F31J8A4yBCUCJdvvI+qt9+LgWEk58FAzR1mFC7+VaBbWjvqXoudZ5JWyc
	o2fWtvwLqQbhKbZSpWdvmFxps+X+1Ae1abQzL+De+Y4v4iQVWpp0/6eyxA+7nAbbF2/ffrSF0xT
	yEht+uVgmw1w5+PVfyewyPxzYZjYLzG8gi4n9I1gMi2MlhXAFWIQThjluDNy9zu29PGyGYFvIP3
	/aCKD+vZ+dnjv8XNtz2HRbxQgjYfUapTiRr0523IFy0fLITe434SWbQHoAjPKl1GfA5+voaym29
	rM3lgjq5cvQiotonU9b9UyYPpPF2JnYhyiLt4tfjGT2Z2/xPS/1Gh1Pi4+Y81s7E6k+w5hlTh+d
	ae1OmdN6B8AWxsox2NgAws+yF6uAbJBduCd58=
X-Received: by 2002:a05:6512:31d0:b0:5c1:5976:1d30 with SMTP id
 2adb3069b0e04-5c580ac09demr1718878e87.57.1797868371874; Mon, 21 Dec 2026
 07:52:51 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: James Widner <jameswidner2@gmail.com>
Date: Mon, 21 Dec 2026 10:52:39 -0500
X-Gm-Features: Aa3M54oG-NVk5Hpsley2l87n7Lrsu2UPoHRVGryJ589oGGBkavb5lG3ejo8hMzA
Message-ID: <CANY+HFcgEaF6dioxZ+77PkKxysj2sNh2bD8pS+R4_2aPA7HmXA@mail.gmail.com>
Subject: [PATCH v2 0/2] virtio: validate admin results and clear migration buffers
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Yishai Hadas <yishaih@nvidia.com>, Alex Williamson <alex@shazbot.org>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Patch 1 checks the length of an admin result. It returns an error if
the device reports more bytes than the driver submitted. Patch 2
clears new and reused VFIO migration buffers. This prevents old data
from appearing in bytes that the device did not write.

In v2, patch 2 also syncs the zeros for DMA and yields between pages.
It accepts a result that fits the submitted buffers if device state
grows after the metadata query. The code in patch 1 is unchanged.

I built an x86_64 kernel and tested the VFIO save path in a QEMU/KVM
guest. Five cases passed. The test checked an honest result, an
oversized result, a new buffer, and a reused PRE_COPY buffer. It also
checked that 5984 unwritten bytes were zero after the device reported
a 6000-byte result. I did not test physical virtio hardware or a
noncoherent system.

James Widner (2):
  virtio-pci: Reject admin results longer than the submitted buffers
  vfio/virtio: Clear device state buffers before DMA

 drivers/vfio/pci/virtio/migrate.c  | 57 +++++++++++++++++++++++++++---
 drivers/virtio/virtio_pci_modern.c | 22 ++++++++++--
 include/linux/virtio.h             |  1 +
 3 files changed, 74 insertions(+), 6 deletions(-)

--
2.43.0
