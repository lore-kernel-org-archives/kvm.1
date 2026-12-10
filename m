Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916793;
	b=xo7tA9McfLV7iVHzDZhQOFqcoNdLIYaW3SFI6LSn2IFLgjGIMu82kaiHzr43ETWMo1+e
	 NDAUhR/0fyAmo6TwPC+DkANdZnclsO3EZM8ulS8TauxUD9OE3IHFJJrtj0fOmYbzRP831
	 bc0A4W/RQB3K9LZk1eFCf34t681tsQ1SfGQnzX+uRNLaQPtyq3PtQVmlP89ki8A069UT/
	 9FhMYPJySQrB4sg7D3Jf7Cu2RInDZDQJ1tC8gA+izQp93JW9+yBbuhrt1MWAAB7I5y1DD
	 9acI2eYRSvvpNCHWj1SrIw+trXM/nsYbSz/xfz7ywTBw3i8Tm3uXCAlOZ6ZwFvalxzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916793;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=BqH83S2YoApdqrqh3x8lxwTnClwtBsgS6UNP3EL1Bj8=;
	b=EJl+xMKGs6q+l5Q9M+0c9QsMBuZ9dA8nuvycNXDxCkOfKGBdW6z813GpP/d59NH2OkV0
	 ClpwgTT6NSUKGADUfzMl7RZ597/3ox3OUoFA9lo3Pgix4/zpjVb+AOmOCHI5S2Ol+ehUi
	 jvNyNKInJSIKRZqj7QxzwtHkKr6YvhqqeuqRqPARt6KDlAbKij/bMEHrR+prZGts2R7hv
	 nr/e4ZdfeHF5JUSegNzKZOHYIvQxcuGUivy9vUBTuDq0xFQbxF/qSXVRkjTlsSDdVRhZK
	 zDU/Nnkvf6eEi6x1j3IKH/Wy8cQcoLQaDMR4wnfxYvvpcLhirhbIxioVCvV+HyTur+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFmb5EdQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D78606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 15:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFmb5EdQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7030E1F00936;
	Thu, 10 Dec 2026 15:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916792;
	bh=BqH83S2YoApdqrqh3x8lxwTnClwtBsgS6UNP3EL1Bj8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=iFmb5EdQooV9ch5hj0o47hDeCnUdji8b+aEmlQZYyHm58Q46bM8G5hHV0nsmTSLXE
	 OHvlLj3Xsb+W4paMTJHNA9ZB9QycGDAErxPQ7BxZW6C8z+jXZAwEAcHaMdMDNAsOR3
	 lOPhH0gyc6KLDjVu/D+xiz9+7CRtuEhm+EfPjZzfO1z+jdZ71Q6PrMkjyddM6xicv6
	 TH2HHwOHicd5E4VX+7rJgUUpLymKFg9kz1nmb4d5ltwTI/GhlaPGDHQdkRi0NcCoUT
	 HW76F/LK9Vd84E4XhByZLETD75D/fe9RHC5vx52a55g6ER9Ce4VJbVhUhiM/T2kV35
	 MJ0hS/AviAqig==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id C6BF0198003A;
	Thu, 10 Dec 2026 10:33:10 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 10:33:10 -0500
X-ME-Sender: <xms:NcYaa7NXY5RwNgFLn9VyyxqXRPsfutAu8yr8KDrGSJwKo7wEY8gbyg>
    <xme:NcYaawz9qV1dfkFG0BRZRR6NBJtE6kaDvP8ug3bb8M8QP0KfwR8m_6RmjzxnNDo-w
    ffsDEsCxc7rGT9imzjRKfWn5qAyJO1FsV4Vsrt3CYdxyj-qdbJV9MHY>
X-ME-Proxy-Cause: dmFkZTF2/6PXUMaJLtvqM+ujQ4Xov3c9sGmd4R0cmFF7VVLylTqo1BP2xRy/nqyI5Dsz7p
    qhdWzUB4IP3d/YSuwSd6pS2PpBY4REAr0JcC8PoCPdhf1FpMsZW2NU/5O6mDb/vx5QDwnU
    Z8Ohxrn2awIyl7TlZFKbih4XHRBbewPRuBFQKa0UANASS4vJ4cnhM6egoY3UCcKMZaOwQP
    dGaqa4ifcfH8HT3UZJGHkctKEsM+puW/tpfnJs/DwMb2nTlkDjy9EXFGyf+iJTgZjc1zJT
    CX3kV76IutwR2r3P1fpb3rCnXSbP/c26gVQK7UZPBSvlOhV5T7pnHdv/g8riRaNtRyePrG
    IJRpN1WRcsrrHIkAx1BPfFZAUuF26I2X7X9GDA1Q6Fl6h+aGZ/wtOfZ4vDePL8ERhznbUs
    vaWSjvMbQC2Yw7vPMSXvyfeg5lLDKER58J+GW6MvQLWOZkFtV3v9UVs0PEb47eZHCGwoY9
    vr/QpggrLzrWnvS9TqYF55pEENB0b1fA4hobNyHgqRE9oHC2O8rm342gLuaXLvv9F2TCN9
    64YZNctXOyME0CJgVMuXdb0QPVxR+1ImR1vdVMRm4swEwnvGyTNTG66OS9kznHmtTQE+IS
    A4Wq9cD+lo8lOuNY2/LJKUVk6LUc+gIPnYg9Mhr4LcvsYMlFqrl0C4gkDWQA
X-ME-Proxy: <xmx:NsYaa7iWG8t6ZiVUlCO1OBMKfYCXSOnUAiuOlcfLUKOs-loxcXxC1w>
    <xmx:NsYaa7u9Ob1CmwAZ6Ctd5pSSJCQiV6ysftMScCxhIevcQFbUUEbE_A>
    <xmx:NsYaa04lM81CVWSNsii_dI0eeSGZC1mxnW3bDdMioj49yT7eROQzow>
    <xmx:NsYaa_NlID7j9iBYwdkPgFZH-QXEnjyILfuLAAmoNun1826a6eyosA>
    <xmx:NsYaa6uJ3avFwDX3mv6k3ySaMWjxjCXB6rJsjPnF4AAGRfVGXJAhm301>
Feedback-ID: i36794607:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8D0F332A009E; Thu, 10 Dec 2026 10:33:09 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A3ORITGpy1Lo
Date: Thu, 10 Dec 2026 16:32:49 +0100
From: "Arnd Bergmann" <arnd@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
Message-Id: <490102f0-0339-433a-93f9-f51913290b24@app.fastmail.com>
In-Reply-To: <sashiko-outbox-261413@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
 <20261210145406.2786343-2-arnd@kernel.org> <sashiko-outbox-261413@kernel.org>
Subject: Re: [PATCH v4 1/4] arm64: kvm: save and restore ACCDATA_EL1 if used by host
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 16:13, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
>>  
>> -	/* The host never uses ACCDATA_EL1 */
>> -	if (!cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA) || !ctxt_is_guest(ctxt))
>> +	/* The hardware does not support ACCDATA_EL1 */
>> +	if (!cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA))
>> +		return false;
>> +
>> +	/* Host context is unused without CONFIG_ARM64_LS64_ACCDATA */
>> +	if (!IS_ENABLED(CONFIG_ARM64_LS64_ACCDATA) &&
>> +	    !ctxt_is_guest(ctxt))
>>  		return false;
>>  
>>  	vcpu = ctxt_to_vcpu(ctxt);
>
> [Severity: High]
> Can ctxt_has_accdata() race with concurrent ID_AA64ISAR1_EL1 updates on VHE
> and corrupt host ACCDATA_EL1?

Right, the described race looks plausible, so I'll revert to the
v3 version that did this in a more robust but slightly slower version:

https://lore.kernel.org/all/f7f2033d-80c5-42d4-9e55-90f2589814a0@app.fastmail.com/#t

     Arnd
