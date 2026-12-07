Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645669;
	b=i0+gkQ6c/Y10xP3DDExDuStHXozjh4+GsDfMafVYLYFYPPnwY50mrJHYUAbyVby8iTQm
	 8BXnTwV9Eubl9e2jhRtZNROQkAGTI6Kq2lQLVLJzfFXPsIH57G4pf7kvZaVQ/6fOMcX/J
	 YrrOkdAvLDNQkxKPv1NXVh15CjlfgjEX1Yd+QNUPCHiaAvaVxLfUtKMgjTEZn5+ZFr8Tv
	 3DhTCWPkHL9RSUAgfw/VQSWz432ep26b2DA9bAGqAaextB4ffFGKyIFN+OoOd4od/8NbY
	 UaEPCF3bAbYGPFMgCKhVaDtt+TelpvrBu8OPfGK4FmXF4Du3hlJc/zbM9KKT5JWS7xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:Date:Message-ID:References;
	bh=qZ+X2jmIowWNMtZSgE9S0q+Z8tzcctOINv/OsoZM51o=;
	b=Jxra9LCOUc/zNetavcbTEHK/YBJsYWFFEVHVkbQDs8ym10PaabVDvEcfaqVKN8Zq6YS/
	 8U2u+zoxCuZ2jKSnBR1rB1z5UtsC7gRlPRFNnIucRW4oZJUZlrLP3ECbKrL60GDsn19mh
	 CJ3ZuS4Z2iCp2nTugBb/FxSltxHi0LaEfZHJ9+xJafk+b/kB7+KVgDPUYG09ICyl8cWGr
	 +CwjOjjZTl9OFNqUWJNnbadBQcZONcTu5Ql/UOfHPOrMxWHcG4L1wKNioJyInhNUf5SyA
	 7fXlqebf9oNLOys+X2axG44R/tzj+jWfm7+4n9tNF+7Lq1pCzZBM6vXtrQwQnRFlV1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+LkCvNH;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44609606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 12:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44609606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+LkCvNH
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so4218853c88.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 04:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645668; x=1797250468; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qZ+X2jmIowWNMtZSgE9S0q+Z8tzcctOINv/OsoZM51o=;
        b=z+LkCvNHrKJN0sDyXb8GRdRWyHQ45yhCYW1SDm4sMRD5DJxHQm8WPpcCDytO8+alh5
         aETkBntyuSWmKVMdSkUB+F0Vf5TQe2fy1SAtqaAySRhkwKX3Yn02DiUKIAf7Xq4CFNZx
         oQq7qRYEpRzZlpOmfmEPz9fBY71kdITG7XdPxkY6xfuBgJMJstw88kapDDexPwkD53uT
         00m3V7LvyCihYCCSmQrmeCmLssXbNm0O+3rg/q31STUsRqBA/jOATzCHP9aQLONfzIL3
         Q8oVykkUDR1UG7nslDiiz3TRMOBl2kNZpKtyJXwRsmQsPNqlak2U2CITNBuFkilDVKBn
         RDow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645668; x=1797250468;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qZ+X2jmIowWNMtZSgE9S0q+Z8tzcctOINv/OsoZM51o=;
        b=1D1zH5kTSIyvLh3jkGNk/XLS3eYpTC2PGq+JxmxAgVakBNRrcAGTsD1AAlnQjlYjHN
         Fl6RDwiifNrmvtdHmY4ZAUtB3Xvo7EbVoQlJ9plKRHkQyjVIV4L0qnmDCVRetV88Enc/
         y0h3L6ilcUMA7WBOS5fSj/IjceCmpPmJPDg54xJL7ycQH6aw57gLOaOw+I9IbE4I5G6a
         5XB/4q5OCAIhZrb7lCazx1jJczRo3iWtM1W5pgFPyx7mbUv7OGCTlyRInWjY0WfstqsL
         GUjUClSwHCB85/xVuYCzdf0XYNADT4JUrj1Lq97AeLCk7SlJgqgg6G/1zFcVkYHVrhh7
         30Mg==
X-Gm-Message-State: AB4q+uGg5VgYOY+pt++NILZilmyNvgjzl5PpPBCS/FloR9Rm1Ydr3iMW
	uJ0mf35dP1TragX+e5e6/+ud8yBESFiykDSyS7X4wW2y6njRl/GB07uE
X-Gm-Gg: AZFdTZfmAw7F3cdocVkH3Rs+c/DhTDpORTwz5DRDP68+v4Eu38CsTKVj3NLzUSptxXu
	157JLT6GntvhfP5NPKqdZ3clHPtoN4XIXieONVWKHtHITDaKaHhCIO++mtWDsA/mmuNLZS+tV6D
	uhXZ3Y6oQFL2llxTXme3lwb1OURmy2zZWFWUXiOtuu/FcA1LueOlSX2fgsSwO9/bMwBYgtmHrFA
	JnxgMmJySnYwm9/52HEND0Zq6Nj7f6IZYL72Wd4qTYg9vRl9j45u6FX7x/TMs8VUfZzf0TFjjc7
	9bXNjejAxW66R484d+F9zcKLjSZY+59dUTxmImZw9KSDVKISEnVEDRyd62YcLyVaM6ZAutrUVCP
	QwB7XeZIDQhwGx6wm1NA7e+iqTps4wrdHuP20u7Q27R1dW24i78miKuaSdqGUo/PaNRTm6whKaH
	jOmrtCe4wl5CMMpP/XW8Y23nD/mSnV/5VVP+yVRExrNfOPXDZGzka4auO/BYg83qlUMNFNz30EV
	41Gw8s9E+GXAASDIEByjcjqEF5IW7t8+gtxY7g43wxjYJkVi0+1rXBPDMMmbdZGqzZQKxU9x7q2
	kL+PBQM1ur++cxq6I8XwkGKs/Ws=
X-Received: by 2002:a05:693c:2183:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38752186620mr11304594eec.22.1796645668118;
        Mon, 07 Dec 2026 04:14:28 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm48051913eec.0.2026.12.07.04.14.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:14:27 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Haoxiang Li <haoxiang_li2024@163.com>, maddy@linux.ibm.com, npiggin@gmail.com, mpe@ellerman.id.au, chleroy@kernel.org, sshegde@linux.ibm.com, hollisb@us.ibm.com, avi@redhat.com, yu.liu@freescale.com
Cc: kvm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Haoxiang Li <haoxiang_li2024@163.com>
Subject: Re: [PATCH] KVM: PPC: Fix a memory leak in kvmppc_e500_init()
In-Reply-To: <20261202091701.9062-1-haoxiang_li2024@163.com>
Date: Mon, 07 Dec 2026 17:43:38 +0530
Message-ID: <zeuhuw3x.ritesh.list@gmail.com>
References: <20261202091701.9062-1-haoxiang_li2024@163.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Haoxiang Li <haoxiang_li2024@163.com> writes:

> kvmppc_booke_init() allocates pages for the Book E exception
> handlers. If the kvm_init() call fails, kvmppc_e500_init()
> returns without freeing those pages. Free the pages on this
> error path.
>
> Fixes: bc8080cbcc88 ("KVM: ppc: E500 core-specific code")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
>  arch/powerpc/kvm/e500.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

Nice catch! Looks good to me. Feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

