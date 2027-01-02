Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871477;
	b=oGgXN//7I/uW32rfs5/55Dv1kocFE9QUDqEYUs/WoKE+E6KA20AyM/8AKQMOuZbYyd8J
	 kgs0jLCZyLNQCVxVwUITsXdKS4hPd3eu6/T9nZVjtQtSPSlkPVj36hilIP2jbk5jKXjLW
	 MAmbLBCI9uqgaSC09Iwkm6mgxeZxz+sHeqzHUbjsQvRI2B3aQhW6x1UrPT6NCllTb6NQI
	 rw9Qlu9ms0PpvDQvST9S+nv9LI5CCN+vckZDO+dM1i2BoX3Q7PBjOeG9/9uJz6DIWh2+i
	 5bLq5Q9QHv8MAmuK9hiTagK1OMGrE0ZyQwySG97gTECuOu+WBmas8qHLNjER9HBHJag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5dOBjNXCPVMJHQhLJ353a1FVh127C8pt+wpUcRMvt4s=;
	b=L8Felu7M4aCHKjMRkn7EtWyaTyUYPqdaOVSRwOs07a1Q4+rQIkL1wmq5PKt3VcGtl/z8
	 kbSHbq59u/fpdjZGOIyhe99KWUuqYIKfTclGy7VZigdKjls9Tszk+HDvkNvsLShQdAlXB
	 4i0XBGTUxS3dpNgXM1ypP9ZvKMgbrBxtuvvEp4WfXQ/HURoT5K/k67o20Ebx60Wk3uCdv
	 rZi/fM/F6gkXACXcTnSt4X2EiREOhoecpDx+DqT9n4T5wD1U3eOFWHvds/Vb0pE8ugSJm
	 f86gsNUsWPDZDhtDmy8C1B7NtxrDdPnDelo2TygxZ4E4H4XHeVvAXaC6uw0+Yq0MFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iREd7rCP;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A97606A683
	for <kvm@vger.kernel.org>; Sat,  2 Jan 2027 06:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A97606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iREd7rCP
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so75535895e9.2
        for <kvm@vger.kernel.org>; Fri, 01 Jan 2027 22:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798871475; x=1799476275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dOBjNXCPVMJHQhLJ353a1FVh127C8pt+wpUcRMvt4s=;
        b=iREd7rCPjJcQx4zS8b39KZp5kOF90JB0OpDJ42R8qwQQtqWoz5Q9l+SDuOD0LPYypS
         vtJpNnJ/s4FEwTQugOPnuIyDfcsDWs9Ta52B0ZHaX2AjqHRRdKlDZlt0Xh88wKOR857J
         C+wHQWSaKJeLKnI0G9JbaO+t0pQO2OaZsK7O0pdfw1or8bLkHXS5oXtNadBY/L1sWzMB
         Rlk1zf7DYs/pDqThiPPSJE4NU0dGkZOnaQz2jWs99kPcvU7ZLN5Tz/sDMirRuf+arAQR
         mMbbtfOw7aqbO5cqVoDZJngl6CorjpRHtzcCCTpdSktaHfR/MfRfInqchhDRSPHDiCeP
         wLmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798871475; x=1799476275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5dOBjNXCPVMJHQhLJ353a1FVh127C8pt+wpUcRMvt4s=;
        b=QaWjGd6BEezKxMzE/VbUDQ8KPFpYm94c9DqwpdYfiUVjLwd4L0GoJy5XEgQQcDEpGj
         Ef6JHoit8cFUzeyJ/FTDFyl0VtwMNrxaiW7r2J4LXE2yysMC33HPRnTBUlrS/EVoQJ6E
         eVfQnAUBiBd4tcbmDXWxMRhourrFzRQfFYQx41hgy/GVBu9uhQFTlmpYrpxTB/vy2BNP
         GJkYFC0OrlFOYHEvXyFmhg7Gnt+YIo6rX7j9X91vy1f7wn8DkbAbpxC7OIyKhDAAfcUF
         ODxtElteQHwBiKdIeoTAdJOguPdvaL8Fto5lMmgn8rJ8vVgIrLEfySASiMMXrVt5G4Kk
         OpZg==
X-Forwarded-Encrypted: i=1; AL+hErG+6Esv4f11esvserQ0G/QyBLi8npGZTHMpSs6qo7Rc6NdhbHy62MzeXDrJ4W8SyB2UIDs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1YVAOLdxLibm1nposo98u14jTHNG11CGL5uk72P4xKlUcbfDJ
	xyi+s+5O7DnZ15V/K6qqBHMlKowAd+rpRCCUZsYB1kS+7UYT2oCIEflk
X-Gm-Gg: AZFdTZds2Q/1wmvcR5Dc4ZtCwOmhO971vJrNPA5ZatfTkEcGWc7DQk0psigETlyH0f8
	4Fs7LEZN99RAFckxq0+s4EPepLCPgk3hHHjr81mt4vZc0fxyOycY1Ggj8T1ICVRe1/4b00QAC1G
	HJL7elwcs+0Le6gVLFUkcusAEAOwYMrnTmgui3LElx7i/b7yLL2N0c55+Zss18Z1OQ3RotPKFTk
	S6yVbxGdzR4V6QQ4f6GFGfYYyhQxa9kcpkBzPjqI8R9ZcuvL+50SmSiez5fg5Wji9i894t/uwI2
	keBnBP0r12onXbicB4nURIh1Y479kt67r23GUvn7ZPNwYcxiMKSPZ3+UMgJ0m3d0Q7zQwTJOAJa
	2xlZSgVuJHh1qtGlK2P4xSWpgnfrS/+CPFoU1oJ2IKaWNXdhxCVB+geZwoOihoYehzOkH75BcRz
	OckgVh7fiHphEFsLyF3lhBFBGZ7lQWSpEUveYjCkT4a6jSL4+eV4EZHZh6+Z9JSh5puoD8k5mzT
	b57RQm6jr3StRtunctm9aEOLRXeHhLRK+HhfmBVY+4+TCepo1rXBzCC7FKlxa5C8ubF8U5KC/RG
	IjcPPRGT0QUoasVraMrqCFpx9fdrRLzmqNNWT/eZmJRCeTOCmDdrmo4N0ShkYOWF43guFkGTckj
	RxW/Ez+ch4B33fQ==
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id 5b1f17b1804b1-4bf320e1018mr320424285e9.11.1798871474823;
        Fri, 01 Jan 2027 22:31:14 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm772090545e9.5.2027.01.01.22.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:31:14 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: sashiko-bot@kernel.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseebashraf091@gmail.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	haseeb.ashraf@siemens.com,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 2/4] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Sat,  2 Jan 2027 11:31:05 +0500
Message-ID: <20270102063105.319632-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-292613@kernel.org>
References: <sashiko-outbox-292613@kernel.org>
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

The repeated offset read, the trap comment and Kconfig wording and the
addition wrap will be fixed in v4. On the other three:

> Does CNTHCTL_EL2.EL1TVT trap an EL0 vtimer access ahead of EL1?

No, with HCR_EL2.TGE == 0, as for KVM guests. Arm ARM DDI 0487 N.a,
CNTV_CTL_EL0 (D24.10.25), MRS access, PDF page 11692:

  elsif EffectivelyAtEL0NotInHost() then
      if CNTKCTL_EL1().EL0VTEN == '0' then
          AArch64_SystemAccessTraptoEL1orEL2(0x18);
      elsif EL2Enabled() && IsFeatureImplemented(FEAT_ECV) &&
            CNTHCTL_EL2().EL1TVT == '1' then      (wrapped here)
          AArch64_SystemAccessTrap(EL2, 0x18);

CNTV_CVAL_EL0 (page 11696) and CNTV_TVAL_EL0 (page 11700) check them in
the same order, and the EL1TVT description says the registers are
trapped to EL2 "unless they are trapped by CNTKCTL_EL1.EL0VTEN"
(CNTHCTL_EL2, D24.10.2, pages 11584 and 11592). The trap helper sends
the EL0 trap to EL1, or to EL2 only if HCR_EL2.TGE is 1 (page 16414).
The exception priorities agree (D1.4.5.6, rule RZFGJP): a configurable
trap routed to EL1 (or to EL2 when HCR_EL2.TGE is 1) is priority 22
(page 7400), and a CNTHCTL_EL2 trap to EL2 is priority 26 (page 7401,
"CNTHCTL_EL2: Any setting").

> Does CNTHCTL_EL2.EL1TVT trap unhandled AArch32 CNTV_* on AC04?

The architecture does trap them (D24.10.2, page 11584): "In AArch32
state, MRC and MCR accesses to the following registers are trapped to
EL2 ...: CNTV_CTL, CNTV_CVAL, CNTV_TVAL". But the capability only
matches AmpereOne (MIDR_AMPERE1A r0p0). On that CPU (MIDR_EL1
0xc00fac40) ID_AA64PFR0_EL1 reads 0x0001000000110011, so EL0 and EL1
are both 0b0001: "EL0 can be executed in AArch64 state only" (D24.2.94,
page 9536). There are no AArch32 guests or compat tasks on these CPUs
whose accesses could be trapped.

> Are EL1TVT/EL1TVCT RES0 or inactive with HCR_EL2.E2H == 0 or
> ID_AA64MMFR0_EL1.ECV == 0?

Both fields are defined in both layouts of CNTHCTL_EL2, the E2H1
variant (page 11581) and the E2H0 variant (page 11589): "EL1TVT, bit
[13] When FEAT_ECV is implemented: ..." and "EL1TVCT, bit [14] When
FEAT_ECV is implemented: ..." (pages 11583 to 11584 and 11591 to
11592). So nVHE (E2H == 0) is covered. They do need FEAT_ECV, which
AmpereOne implements, and the control "applies regardless of the value
of the CNTHCTL_EL2.ECV bit" (page 11584).
