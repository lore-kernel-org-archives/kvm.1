Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.129.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906849;
	b=YNuSAFXYcaZKPtwXOyB88x+fKmTFwrVoy+Gy9vB/7dhBhZQ9gUFW7q3PiEFaH6DJ063M
	 bdx4+7GswdhXLqqKR5RhC4l1iTuWjoGKPEL8wJsthr4UCzgWkphc7MQUt7qDkyGwDrGr+
	 DVvTtsvHn4OFp72Hb6phsi1FH5jlK3HOldCC3BGE2Jczp1f9cJKsE+uSuKP7xYnZfj1em
	 IxneGD6XKm15j4UgoutcOMhBcmT+N4K/MvOHP01NBuW2rf0+ZMByJCft20wCGbiL6VvnR
	 6ZamNfVCa7DinoQ2ptnJuTfj+r13ASRfho2NINp10bVoQT/YGRlEdsRzabWPEQj4LNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906849;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Content-Type;
	bh=8mGIPjYh/m91s8c4dEGIBFUOCxTgoZMzNYjs8tBkVv8=;
	b=T/IXUMhfiPhbuPYisvHIUEC6OZdv1s+QbegMmo/SZuUQoJJpTusxihAE7PTXHTozEEKd
	 rjBxwmBq5uECzpoBo8w5XoU0M4g615mXGKhlmoLhCfHj550Td2+YoJUSrbFkbY1uE+m6M
	 22rLJkJqBvVBuECuTc2NNIwccHQ1fp+AEOz5kbifesk9HII6SmUCDG0okn+DZc4Ti6x8X
	 yWh3ua+Fg3cOVjvbzv1eYm5eCQYojxeluNNaUBjXbvzYeBKmATudaJVWE2uzSGFkibses
	 pwVyaFqJw3UzISxVF5pztFEPEiqhb1fCEWWBcK55GuPer98p0PPCjxrrzFV0KNHQuLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pond.sub.org;
	spf=pass smtp.mailfrom=pond.sub.org;
	dkim=pass header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=mVwG7Lea;
	arc=none smtp.remote-ip=94.130.129.15
Received: from oxygen.pond.sub.org (oxygen.pond.sub.org [94.130.129.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2D3606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 12:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pond.sub.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pond.sub.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=mVwG7Lea
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
	t=1796906830; bh=xuvX+pvUBN1NlU016M0GlBsICvgg5yUWc1oBtCYvX2E=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=mVwG7Lea2TrznYzGsHIqK7Im85/waImcLryhovKcajLE/cFkowCcRL4xCcVnNwvrt
	 nw6BLCWweNRtSJ2JtVC/lWf9uLHUK7UtWd4ob2F8IK4Oi0s5es7zvv8rg7FKH9usDU
	 wZaySPnviHKHTdDRrtK216exBTjq3r3SCgbvFJCc=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de [79.208.69.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by oxygen.pond.sub.org (Postfix) with ESMTPSA id 33D3D1FF3A;
	Thu, 10 Dec 2026 13:47:10 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
	id 8BBC321E6A04; Thu, 10 Dec 2026 13:47:24 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Khushit Shah <khushit.shah@nutanix.com>
Cc: qemu-devel@nongnu.org,  qemu-arm@nongnu.org,  peter.maydell@linaro.org,
  eric.auger@redhat.com,  eric.auger.pro@gmail.com,
  richard.henderson@linaro.org,  pbonzini@redhat.com,
  philmd@oss.qualcomm.com,  eblake@redhat.com,  zhao1.liu@intel.com,
  cohuck@redhat.com,  skolothumtho@nvidia.com,  mbawa@redhat.com,
  shaju.abraham@nutanix.com,  jsnow@redhat.com,  crosa@redhat.com,
  kvm@vger.kernel.org
Subject: Re: [RFC PATCH v5 19/21] qmp: add query-cpu-props-info command
In-Reply-To: <20261208153936.1773531-20-khushit.shah@nutanix.com> (Khushit
	Shah's message of "Tue, 8 Dec 2026 15:39:34 +0000")
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
	<20261208153936.1773531-20-khushit.shah@nutanix.com>
Date: Thu, 10 Dec 2026 13:47:24 +0100
Message-ID: <87o6atfgkj.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Khushit Shah <khushit.shah@nutanix.com> writes:

> Introduce the 'query-cpu-props-info' QMP command. For each CPU model
> property, it reports the type (boolean or number) and the set of values
> supported under the active accelerator, host and machine state.

This is an introspection interface.  I'd like to understand how it
relates to existing introspection interfaces like QAPI/QMP and QOM
introspection.  Statement, not a question for you.  Questions are
further down :)

> This helps the management stack to discover which values are supported
> for a given CPU property. This is especially important for non-boolean
> properties, where knowing that the host has value 'x' does not
> inherently reveal the full range of valid values supported on the host.
> For example, an Arm host with CTR_EL0.L1Ip=3 (PIPT) also allows 2
> (VIPT) but a host with CTR_EL0.L1Ip=2 does not allow CTR_EL0.L1Ip=3
> for a guest. Note that the returned values are per-property only, not
> every valid combinations of the property values are supported. For
> example, on x86, vmx=off and VMX sub-features like vmx-mbec=on is not a
> valid combination, and on Arm, something like SVE=off and some SVE
> related ZFR0 fields being non-zero is not valid.

To make sense of this, I had to refer back to the cover letter, which
has example output for the new command:

        {
            "name": "SYSREG_ID_AA64ISAR0_EL1_AES",
            "supported-values": [
                { "min": 2, "max": 2 },
                { "min": 1, "max": 1 },
                { "min": 0, "max": 0 }
            ],
            "type": "number"
        },
        {
            "name": "sve",
            "supported-values": [ true, false ],
            "type": "boolean"
        }

Please consider repeating the example in the commit message or even the
QAPI schema.

The example doesn't show the exact command invocation.  Peeking ahead, I
see the command doesn't take arguments.  The commit message says it
reports "for each CPU model property".  The QAPI schema doc comment is a
bit more verbose:

    # Return information about the CPU model properties.  For each
    # property it reports the values supported under the active
    # accelerator, host and machine state.
    #
    # The supported values are relative to current CPU and machine state,
    # changing CPU options or machine options will affect the supported
    # values.

What is the "current CPU"?  QMP has no concept of a current CPU.  What
if the machine has more than one?  What if it has different ones?  How
would I get information on all of them?

> For numerical properties, the supported values are expressed as a list
> of inclusive {min, max} ranges. For boolean properties, they are
> represented as a list of true/false values.

Further up, you justified the command: "This helps the management stack
to discover which values are supported for a given CPU property", and
also clarified that supported means "supported under the active
accelerator, host and machine state."

But then you wrote that "the returned values are per-property only, not
every valid combinations of the property values are supported".  So, you
can't actually discover which values *are* supported in the current
state, but only which values *may be*.  Now, this may still satisfy the
needs of management applications.  To be reasonably confident it does,
we need to understand them.  Can you give me *concrete* use cases?

Once I understand the problem this command solves, I will review its
QAPI schema.

> The command and its return types (CpuPropertyType, CpuPropertyInfo and
> friends) are defined in qapi/machine.json rather than an Arm-specific
> schema, since the concept applies to other targets (e.g. x86, RISC-V)
> too. Targets that do not implement it return an error.
> (The following commit implements the command for Arm KVM.)
>
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
