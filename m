Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797717794;
	b=KH78lMDb33OR3EC8vNFDR17VkJn4v95yWH9b2Pc6DJLZSiT7fBGCFZoNm5NKw6qjUYYu
	 FSCisOD7eb4rz2wJaqf9q9UcivLX42SS9JvXRze6zUwDKoppWsPrmTUhOhuvsh48LoLXm
	 Mkq9PTOVdUHgfdvIRj4x8Q2UElksYuoSH2yu7TIy2oBTMSzIJAN7BaoRX73ZPlRaqYXCK
	 UDRzodETQyBB8dGeydLe7DjBwzXTx7aEaGArk0rXOXXxKz0DXEXrJv2fkPUgdfkEZmNv0
	 7TgN0/y5DN4fTxKEKj8uQfNJjUM7m36n8q8eVw/INS08DofvM1yU5M4QazhxwRbdkkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=I75yMuTBRqZBHGTHPKNHnMCloDQF6BUceYH+rHb3HHM=;
	b=BFofCsu19mEaDBLqSeUswrdJlbJZVgs2l86nFB4i+VWIOwIXGlwnfD4uWAFa5F0Dhjky
	 oz7+GOncaLEZYcqjOchyNHWEHoglI8LxZBV5h/OCFIaqpQt0cWK1QF5VkLd/E1JXNFSsW
	 rwPBRy/WZhz8aRnzZFkZyleW3y1y07n1UVZVGWVByIR+8R52GFcD74BSWz0bQpq2Of36J
	 5Jb8UKxce+9Q+YaMU2rtRjQa59JOlb4MG0rmGTn3Jnb7vH2cPD6Ifww5nOp9OyZjgdpMz
	 Dtq1/qOr7Ny4IegPd5C+8Fx400CVv7HOEfzWUGZN3tVuGzXcw+CtLSY8igcVwTToNnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZwliNlm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B23606A336
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 22:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B23606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZwliNlm
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f715e64388so601325ad.0
        for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 14:03:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797717793; cv=none;
        d=google.com; s=arc-20260327;
        b=Lawtrq08fKxSEw2R5mGUZ7S6STXBLrHcFVX1p//1FvDdcDVzuyY3cskOrA2aM8d/5H
         b7CCYhW6mhTulvzTd080c8TpqNT9uU5yWgY8I55e9Me/8A6PKMPSCuxCgmMzC15d6EA/
         h/OA7E+fJaav7kz+e7XrxS4reR+OCkL1IVTcKcPGBTDZNhuYASOAt0lgCNccYBfeNVre
         bleuIL7TyZkkJweUcYHKFKMNOhbndbqvMeE54+fCoxFYmvV92NgIDtdGV38maYYpPaJ/
         Ha9fHzd1bgenBCcY7CAHzieT1snWh6khIrKZoRRV9ArpjgfP9E1UUPq4ICOcwfWuyCIs
         Ayow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=I75yMuTBRqZBHGTHPKNHnMCloDQF6BUceYH+rHb3HHM=;
        fh=7fyuCtI/Yq+YQGc/fJnwA9ByziAqk/4bOv/y9ByWZIE=;
        b=NFjCUYPCJ239zNPU1WG8uvmTBlcqgBR72KDJIwk4hIdqVcJ/SFg8wbZsvdTVCY7Dlc
         dlYbN2ovppdbGd29lgVlndH/diGfMaO2WSVLEJNuI4ZNnvOgNECzgfCqseh8+/USMcGu
         3pM75q8ntHex6XwmdCCEWH9rckkJFeoM2PwiQxC9G/dmEohfnBaO44dTOrtur4ewZRsZ
         TZ32SNFgAZoWXIpgwnWN51LLh54gGaySakppuygdFAQ+hxa4rxU7GqAbiUbOLU1fCXAx
         WwINkZy4zvby6ruW5PqkxZ5eRxMHCJSf3VIruk5zdmJ3zHv+ct3Be/HCEgzMGf/zpwt2
         C0qA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717793; x=1798322593; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I75yMuTBRqZBHGTHPKNHnMCloDQF6BUceYH+rHb3HHM=;
        b=uZwliNlm81BzNRwCwRDNOqIDJ4bgB8MFe2QuCyv+U7USfgdNBeINeaBElfr7pdYV9P
         oZC9HADDXtRSQgchmBr2KItabT5Mfu5rH1xDnvIhtD5DkRgrf0Ex6bWT/XFGTK7t+73m
         7mVjQpDXvtW9Uyh0HrwNAYyCZE87x/oAlgMHGdrRm119MR5tICioJA/CXk8RFrtu8X5Q
         HnssNdCUhcHViAhpiimMD0ATPfbNG3rXaqGb6JbSJYt0oh1OVN2vkwMOLqzU5jMAJTvA
         Vdg3iA2BAfX4g4V1RMpLSPSQ/IZw7nF/0Y0ZFieOkysx2FqsyqINZEcT0ITvS6c8GNK5
         lqgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717793; x=1798322593;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I75yMuTBRqZBHGTHPKNHnMCloDQF6BUceYH+rHb3HHM=;
        b=se2tg2XNpPvZyfLN4p7IchU6pCFfm1xm2sZBYaiDqnMRCt05EiIewa83cLnfKZYpVv
         yHXShX7qiyBPxcCwuLl0+FXgFSQxQRjVhQ7a7qwB501fU3c0dIkkKnCqHjuyT41SiDj7
         GDJ0NsvrP6pXi7j8Po4bbeqhSaBAcsa02YOEsloD+mCovqyrnfc6WS3mIWeAAfdvhmxU
         +ZjLS37WzVncm/bMVGOmpxPxrznjl7hE1WMGbFjvMU2d+056u3COtHFF5xRDL63iuyJm
         mPfDn6lXNBJlCBnvs7TvIVf7IIXqRIYxpz+9KDL09DjSy5Bc/uBmEDghD0PdittPVPnW
         TU+w==
X-Gm-Message-State: AB4q+uG9VR5wsBlirA7Mo7Y3EA9Ei3Fm3u7RtYbxZj8B6X6hsyR3VM0W
	WRddRq1U7aMjlu0c5N7Aojzn71ZA0WjLaWKKF8HvcgQA2IWMZMpNHk0ffu3G31QZ6B8AHt8yCZ3
	H1n/2UXgIr2lvOdgCYktbXm5YaqLIWWUz3Gya
X-Gm-Gg: AZFdTZcf9ejD0Pl5cbbsilsCxejxEXmVJ6aF7LQf9ZFYREn49d6+ONgKZDU+2s0DgVj
	cCkKH7CFcnQ8+tLWeFFY1RS9S7nwQO6EElQ7H7nRkkyhPEzDbta45wskdu+3FUFdMQqebvaMnVk
	TYlZoOEOqizVGjzJwJGhFuGRy+TU5nOsPyE4U8v2GBSZqtqYZ8OAOda7tlTq2c2hG96QvmkEycz
	SrKKDv+aeYpHA2b+e8M5kuMy00ndlOonyVEESuWuqwMwKUTlu4IsX7OFn9/u6DddygAPw0AXPzs
	29K1vbqp/3chT8mfLoiZQB59pfxhGK/CayGklpgX2Ap5zStZQLe+9oyNpsfNIn8TNP7iqFWd+YW
	O2I/Rq7gMP8u5xONxXp+XZIq1+vglr0tABmJTRDZ3wMY0JmT1l6NDotXe8FU00F9vdpBj7YuRvh
	n2gq0noijIn6hd+rkGRr5WgecInye8aUpbTZf6vzoISArsYuAUXhQOC0xeUnGGCn+NM9xBZ6DXY
	pXv3K1m81kAxa2/z05fRQ==
X-Received: by 2002:a17:902:e5c5:b0:2f1:ac49:7e28 with SMTP id
 d9443c01a7336-2f590da9fe8mr22126395ad.43.1797717793229; Sat, 19 Dec 2026
 14:03:13 -0800 (PST)
Received: from 472345462502 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 14:03:12 -0800
From: weibeu <deepakrajko14@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 14:03:12 -0800
X-Gm-Features: Aa3M54rKyFD5svgswUweFpOcu4f17zEJ7btMO2RfOUXSU9xXaLzCevUViaCmNvE
Message-ID: <CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com>
Subject: [REGRESSION] KVM: VMX: EPT misconfig during vectoring loops
To: kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Ivan Orlov <iorlov@amazon.com>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

A guest can make one vCPU's `KVM_RUN` spin without returning to userspace.

At mainline a7074f67f842, `handle_ept_misconfig()` is at
arch/x86/kvm/vmx/vmx.c:6009-6027; its check is at vmx.c:1784-1805.

Map the guest IDT page to a GPA without a KVM memslot. Read it once and
complete the MMIO exit, so KVM installs an MMIO SPTE. Load IDTR from
that page and execute UD2. For nested VMX, map the L2 IDT through EPT12
to an L1 GPA without a memslot and clear the VMCS12 exception bitmap.

On v6.18.54, a signal ended both tests after two seconds. A nested
trace counted 43,795,744 `handle_ept_misconfig()` calls in 600 seconds
(about 73,000/s), with no progress or kernel diagnostic.

The IDT gate read leaves valid IDT-vectoring information on the exit.
`vmx_check_emulate_instruction()` returns `X86EMUL_UNHANDLEABLE_VECTORING`.
`handle_ept_misconfig()` treats that nonzero result as handled and
returns 1. KVM re-enters with the event pending and takes the same exit.
The EPT violation path instead reports `KVM_INTERNAL_ERROR_DELIVERY_EV`
through `x86_emulate_instruction()` (x86.c:6394-6396).

Commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in
check_emulate_instruction()"), first released in v6.14, moved the
vectoring check and exempted EPT misconfig from the dispatcher exit.

Reproduced on a7074f67f842e58e67310f62c9c6cf7f575798ec (x86_64
 defconfig, KVM and kvm-intel built in, in a KVM guest on an Intel Xeon
 Gold 5222): two selftests, one nested and one not nested, each with the
 IDT in an MMIO page that was read once, stop on a 2 s watchdog because
 KVM_RUN does not return; no kernel log line. With
 `handle_ept_misconfig()` changed to report KVM_INTERNAL_ERROR_DELIVERY_EV
 when `vmx_check_emulate_instruction()` returns
 X86EMUL_UNHANDLEABLE_VECTORING, both pass (exit reason, suberror,
 ndata 5, data[3] equal to the IDT gate GPA). Same result on v6.18.54.

`handle_ept_misconfig()` could report `KVM_INTERNAL_ERROR_DELIVERY_EV`
for the vectoring rejection, as the EPT violation path does. Nested
and non-nested selftests are available on request.

Please carry this credit into the fix:
Reported-by: weibeu <deepakrajko14@gmail.com>
https://github.com/weibeu

weibeu
https://github.com/weibeu
