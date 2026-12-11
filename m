Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997222;
	b=hQP1oiuNjC0dDJTSM7jDch3ERYPuPn9qHKqZrQfUgeutSJ5trIaq1BSTLVN610v3kOc7
	 SAZgpbC8HvmvRJCxvQ4ydRTHufc6GRxLB7TUMGY2cDfytjQAFC/Kf5D30+IXix3YfZT1j
	 IIX8eoXp0s3w7q1FZ8yYow7wqEtmXuAtxwIyvLlg6Yrw8h4B6GiczsHQU9u5zeABSKxC2
	 0w1xh5JNXbRZdt9PtHvClI8uWGOQ/0zIyhAcbkuBlXIv+RwcYWOA0rC4/8R7B/JzwRXGB
	 QgIiPdiquRGRIDNOcAu2YujAhiaRfj/xOTS8OzBldHlqoX3k6nZPWlJrcREwc3VCluQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yP32lKt9crsLRbOXEUFDyH40FiiPwnUFv6edtmL4/VM=;
	b=RmsfMwuVwdfaD9gcY7hi38LHCHypBSHc9LSpJ6GgHVD9U5kpj7rm+LvgUAa2t27cZjk3
	 OIS/JRz+pn4502WoAXjbPmeYyXwEuvQZ4ddXphbPDdo1OYv0k+sraz98llnHJo5fhXz8Z
	 hixq+GaNdOxjFWCohM1NJ+CCPwZYU8xF1Vta2iTcMzkqHxyD1Pv/LvEK4IovNnsBgu6EX
	 B6T1G2O5LyqHJdI4pxdwDz5bzBTdEJfTsbtXFxIlH/5mLTMLRhYLpFvH1wDOwonP5NILZ
	 XG3w+D7KmaWzN4Tf6QyJsM65CrQt4DtuGtOKF9lZMKBc+VnSI2H5sHqLorsg/iHNM4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRTsmGWW;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD17606A325
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 13:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD17606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRTsmGWW
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so1080665e9.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 05:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997220; x=1797602020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yP32lKt9crsLRbOXEUFDyH40FiiPwnUFv6edtmL4/VM=;
        b=LRTsmGWWPbNaDYVuQJKALTnuMZx+hefiXEaGoABCXUf//ZStuSVsQMJFkX0s84Fedx
         opvKrnZSBqfI7YRItYTyK9TQPS3po9MGG8Dz2uTGLufmAdOJxoVHXbVCY/XM8z84yLve
         pslRwASm33E0i6OVY7hdwtuxdq43bnw1YFv+0NHsur8w/tG69zRSQHhLgP6m/BX0KwAE
         A8SZ5ZMEqJRJIYRWQBaQ/J7CvqAfMNI0NSsDAJsPoAaFk90o0UfcRsJ9yHgr2CNUTx5L
         LyWRj7w6byQNRQJTlR07CBxCeJ5rPeRwEgCh9bLDo3Nyah1xEh1xk91+u0N6rHDyq8hA
         +wYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997220; x=1797602020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yP32lKt9crsLRbOXEUFDyH40FiiPwnUFv6edtmL4/VM=;
        b=W84LVbHambNmFKLnUgxPnNeHF65sVR4KlEiPEwmPLQE1vR/XsoRIrn9eFcoczW68F2
         eNMpL5QJObVBmg2QeIMEfdTaqWfBErP3ELukeGXCG2iYR97507O4M15b9AC1pGQl0mdU
         1p1a/nR0SWGG7NUvQpCUQaZ+Hhk1Lg0Dhn8epfTzzLzP/5AUnoGJHfZUigCmISgV0jPF
         i60diWwwFbKgDao3S2rrfcpYTQZkpCiq+7GJIcd5Np1W0Bc36bUuSz3SxvqwTSgUv53t
         cujA2DxMYGpc0zY44J+cz5U4EOjhyYiTxBB3yQmxXEmuoJD6pYyqcgpGBIjUp3LdogPS
         Q5eQ==
X-Forwarded-Encrypted: i=1; AL+hErFC08uPKB6V0+4GiSHdReH0CaVowUXDVdqOTVcoopDTwfHZ6hI2OEX2d1yGNvlYkxZMzRk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bn5ewevGj5FdJoWcJ2R/vE/nb4h4p6VcLpTH6Wg7wLADMElRo
	RPEZvPg465t+qGFiwKyrNAJJL7dqLpXei4aW4uSpqqoHeObZavZvfep0
X-Gm-Gg: AZFdTZcdmWvXCXPuIkfl0NGMPHDooiBPLlUZt+n+hi97iictIGvyhAxNXdsxbuYxKL6
	Ow/kGeICqvOr1mZiptqzz5Mu+IjtinqChiZqzGM2ppxhwWx1idPFb56wshyNkofXGCdFc4ztg+7
	mcmPBfwnfX1OkIbda33u70BiEhcKcBM9dt+dDMKxot1nzU+C/z4CzOF4pfp7UypQMcOF1oO3/SH
	xbRkFbgQ3s0CRjUXuc7KWNaufjyDcnUtM9KTAolU2UBPRQ2VPaAl8ElOaZ/TfHXit6CQ/z4K/mw
	1LuqOv/h5Q387/0uxPUqlo+KZDj46vQX2HVTrjI+TPQgDdkFirLDdiJ5C65DzxxePSOSuiPnEZ9
	VZ8ZPv7ylBLLsHbrcuiBXF1XFNS9BwRcBZIG2ewj+/XVYyxftnTHuGSYYlVEDL7Q9a0Priy4phw
	dEqiVXbq9izE51Nso7R9cYVrc2otxO2RJHaO/cRKGFSjMUZgqSSIycsTkQq/uID59YMrLR0viGg
	15seXr4q92RGf+FLEoFzOZyLDPwx24lh5kIbvcK4uwaFFAisYm3nG2Y3lEXg05mTof37ppIizC+
	gZOm2d+roHZqj3Ag2S4+sRW0evczZKu/f2MT/W5WmYDl4iRYCZ/BkzW29W2pI3jQylJXEuv/8tB
	2Q+9UN8FmDcno1y37dg73DOfTFRe8gWkhY0ADVyJ9
X-Received: by 2002:a05:600c:5909:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bc277f7bf1mr39644945e9.0.1796997217873;
        Fri, 11 Dec 2026 05:53:37 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47e991sm39566385e9.6.2026.12.11.05.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:53:37 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Alex Williamson <alex@shazbot.org>,
	Leon Romanovsky <leon@kernel.org>,
	kvm@vger.kernel.org (open list:VFIO PCI DEVICE SPECIFIC DRIVERS)
Subject: [PATCH] vfio/mlx5: fix page list indexing in mlx5vf_add_pages() error path
Date: Fri, 11 Dec 2026 14:52:54 +0100
Message-ID: <20261211135255.61351-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

mlx5vf_add_pages() takes a 'struct page ***page_list', but its error
path frees the already allocated pages with '*page_list[i]', which is
parsed as '*(page_list[i])'. For i >= 1 this indexes past the caller's
single 'struct page **' variable (buf->page_list or recv_buf->page_list)
and dereferences whatever follows it in the structure.

When alloc_pages_bulk() partially fills the array and a later call
returns 0 (e.g. memcg limit hit with GFP_KERNEL_ACCOUNT), this leads to
an invalid pointer dereference and __free_page() on a bogus page, while
the really allocated pages are leaked.

Use '(*page_list)[i]' instead.

Fixes: 089803c40193 ("vfio/mlx5: Enable the DMA link API")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/vfio/pci/mlx5/cmd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vfio/pci/mlx5/cmd.c b/drivers/vfio/pci/mlx5/cmd.c
index 04180035a7fe..8e8514f2660f 100644
--- a/drivers/vfio/pci/mlx5/cmd.c
+++ b/drivers/vfio/pci/mlx5/cmd.c
@@ -518,7 +518,7 @@ static int mlx5vf_add_pages(struct page ***page_list, unsigned int npages)
 
 err:
 	for (i = 0; i < done; i++)
-		__free_page(*page_list[i]);
+		__free_page((*page_list)[i]);
 
 	kvfree(*page_list);
 	*page_list = NULL;
-- 
2.53.0

