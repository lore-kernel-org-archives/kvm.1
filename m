Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625178;
	b=5kh6TH87uaIZpN3wWmwfi29BQ4s664n6PgJNncfe/tKJnK/BFArOAE7SH0m4c6XSJePI
	 c9VRPShAr9y6ZBCESfms3lrPvbIznL7kjyED10GTSwhbCYZhZUMIv59TMYDWEYZNBsH0Y
	 5a5hbPhDqQr4RX5Av3dgm4k4Papxut2y5wMe4EOtbDOnaglqQlyKjsZAP05rnCjlwin4C
	 VgcrhQcM8U8lRdKafVoZoKAC0pIcuUsBjWmNsJ7dWqp4Z4gftNAD2s0N0K2gYCt9iTn6W
	 YCxkf+vqRHXNnDcT1+W+khMr5U1wNI5Kjxb83A6FKp7Bx7sFDh9dDmIbfMYYxyTJ75w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JPGEdE81ZCBDL0zL3+IIo/7LniyxjL57oEZMoKUNtAw=;
	b=0F0uDEcc+KPTUmQceb6pwyF3KeThh9WAA7TBDh2EjqXUEd1wTKl04zoyLkOFMV2uyNX+
	 nwXnaQWleAv3Pk+V/VbbwS2xAzQjMmo95i4hphau+pEWb2YeaGBLDvQfMJb8wMcXpG4pb
	 B+hZkeeHvM94pWKujG/vteO7B/9B+qjxvZFpGSR/PQeVwvVct1Fp3jcA8tvuCHXeje2CB
	 bKD94JqIc8BtylhOj2dO6eLxItRDkaV+NSG203tjg4U+ubOAnB/3yDD9UuV/uTSrT2cJB
	 6Hahhc6xv2a8xVcmrJ9xL7WKp62uTmpQbIqYn/QHpcdYUsZQ42ZNC/SLIHODy2aUewQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQuWGxHu;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6AD606A31F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 06:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F6AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQuWGxHu
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38753d0732aso1199944eec.1
        for <kvm@vger.kernel.org>; Sun, 06 Dec 2026 22:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625177; x=1797229977; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JPGEdE81ZCBDL0zL3+IIo/7LniyxjL57oEZMoKUNtAw=;
        b=nQuWGxHu82FZnUFQZ+O9rfHyoyLmjwdycvNrpUkxiiC5g8xkAiLePglRnSrlfOpUwJ
         SemVuzqeic9r5UBC9o0sT2ApQLWmh2S20WGfuu6AOZyIxMDpMmFwuplyQemRwNM0K3qG
         TMtdh2tQMRNWRkJ/LsCMNSh0RNmMWF7YiDy8LJE+g4S3fAQaipQLRP3E6CRciWqP413f
         vObOb3kbJJ5Aho5zkV7DOaTJ5oqAwcupzIdDgx8dCdpral4DQ2kOuZLXakIxG3LDtqo1
         faG0PguAsFr+hvQnj1Ve0hSlPIM2z79ssyA6O9EsMJtMnSh6mqWPeOzQAQTSRaPqcatK
         eWBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625177; x=1797229977;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JPGEdE81ZCBDL0zL3+IIo/7LniyxjL57oEZMoKUNtAw=;
        b=UsMYAeYCaUytaPT2I2RvUiIKTpIOC1pxwyi6W1T1ZlYGU/k2z9T+hcPzN1pBrQJgOv
         qQt1O81slz1ck4ock6LkI7D31uE80aY0XzQLnpU+idV07jgGK/UMVw9weLRlRfzZgotj
         MyHTgiCcVQ9WKvU/nha+U1dBsSnaC0+JtAxBaj7QzZ7s9/Q49paryN0zTi33+wzq73Ul
         f7MEAIg2HHjgUz1+ZDzJSsb6jJBnF6WoSjAMlTTTcexdn2SyPMauhibQlyo7QoxdnM1n
         1j9SNcFLNdoi45Q9sjE0pSXdeyIhasVaJZFCfir+bLq8EFt7FShm+OKOYmEkeX7Jr7Iv
         xrZQ==
X-Forwarded-Encrypted: i=1; AL+hErEnVoTZBRTeh5qu8X0GAKoe+pisnnEyuMEQkZv2i/x8p3EMr+bbIlb46ChRWrW57dpdb0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ5YIdk357TrIeuF8VJMfONjZ7kqq95TYzuqoVmbFVZuWJIghd
	nf613R59YR6Xbef99Hk20y+/5X8+b+a7lm3s5WGJLA2h5Xwp0nnfP7b7
X-Gm-Gg: AZFdTZdaFSp0KuIF0jDJi4+m2BahAmG00hDYJuvVSMu6m2dpbNUu6qeCAY5YlUY6xzg
	uhPbVspjSsZQ6iydvlgJ9duDc5Dcnnug16fxOl+YaS/7G8aClxCureM1yY9Tu9os3NBCbyp4rmf
	zTD0IqoLKmqqWoI+EAWo7GqYBF1BvnQMXeUOVBKZkOahi99rEoKzERlvBzmpOjMK1CLWNuSfZYH
	3Tgq1zfeI1eJ3f1GH8IuDHU0OjGdd3veAUOKUNekjyRBks83ze96Ko0MqNDDI3+Uu8ioGH5U4Ke
	l62AZZOleE+sXqJzczKY4XPKqBRCF6C1IcnZX3Q4xljnht5yWIjA3UyeXpY1QXpflvqADE4ISnM
	BMkGttzjh/fARegZAHIlmVTojM2mklgekG8ZNj2mRi+KabLmOEufjJmSlAXrRBM6ECWgJewp6hT
	crtZY5TfXokyRNblPbgcUhrjfFMK27lS5AM7r7n7N1CZCSsE4lZHA4i1nDYrxud0ShTwl9g2l07
	j+n7b0ygGYSdmE8cXbGATbvfv4nHX6QOlQ0TYt7dO+ghina/Gw2cC0Z9PdqnASDrsOorXuux660
	rfkbfK1ShTJwioP+BtIJI20kMo8AxFWvGNZWFkoJKtcxBVp0sJZNwXZwF5PDtheoGN0bJ/akV7w
	I8RWrqho=
X-Received: by 2002:a05:693c:20c9:10b0:386:b26b:d67a with SMTP id 5a478bee46e88-38756aa4c35mr7803622eec.12.1796625176557;
        Sun, 06 Dec 2026 22:32:56 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm44114411eec.0.2026.12.06.22.32.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:32:56 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Anup Patel <anup@brainfault.org>
Cc: Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH] RISC-V: KVM: Do not emulate CSR accesses from VU-mode as VS-mode
Date: Mon,  7 Dec 2026 06:32:51 +0000
Message-ID: <20261207063252.3600695-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201035408.3734383-1-youzih27@gmail.com>
References: <20261201035408.3734383-1-youzih27@gmail.com>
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

One correction to the changelog. KVM emulates these accesses on the
software IMSIC file, so the effect described in the first bullet
depends on how the guest's IMSIC is backed. It should read:

 - sireg and stopei. sireg reads or writes whichever register the guest
   kernel last selected in siselect: an iprio register in every
   configuration, an IMSIC register when the guest's IMSIC is emulated
   in software. In the latter case, "csrrw x0, stopei, x0" in guest user
   mode also claims and drops the top pending guest external interrupt.

The code change stays the same. I can send a v2 with this wording if
that is easier for you.

Thanks,
Zihui
