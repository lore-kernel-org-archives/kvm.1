Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.187.255.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143945;
	b=YPoayJVQunwgt7dcuKYJHBxpzgaXygj60FIcnf6JiCrYS/iu219yI0wZUuDu8iQhQxcd
	 ZrM8KvWPn0FjTjjskXyYZTD45itRh3ppmjd7fUM5YUpH2ybev+Vrx2tE2WmwwM0Wxaj6l
	 tAs6LGUo9rjYcMsQRCgDSyo3CkKQGLJqDLP2Z3eilvj0QRk9OSzBDq4ESXncKNv+Od8Hq
	 Z2vXaKUsuzcZ2XkwWjbk+9Etmd2UCNA4jrzzMNDo16uFMjDt1mwEandq7Y61ROgnL2Dpi
	 hsjU++g38Asl1OhHdazYfGFLmyDb86JzD2iHdRkSC1jD32iIq7vxtT5GiUv0h1aNVHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=c54qog18Q3Xi/QJUEdkdheRovyrVtHhQd5vqaVk3Szg=;
	b=ZZ4sE7UtEuxGQvFDOxfA7Kv94NjnSiEHHAI9JOMqwzbwXFFMWp95XDUQYmORykD9ej1O
	 HVk9Wp8aoc/1MTpcQn0QhfJ6kHZzobFo1AsQNSnKEIzbGVY0XF/7Yq8URZIkcCDZyOXdx
	 /TuH5noh8p89TqjDwSCRDjXRxJznd2vhh+bFcSz9t011kx6mqJR52RHCfnG0kEvLObXKn
	 fvSTHcwhSuFYvWSRNUr6UYnL5b+2F+H4ZLnPy296iX75fecfhI5OjbhpiapvK3oYnFcWd
	 m3V5FcjfwH1/js1pm57W0VbupjZojJ7yWIzDZUBsNik0qej3arBRUiSCfbzBC8rT8Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tum.de;
	spf=pass smtp.mailfrom=tum.de;
	dkim=pass header.d=tum.de header.i=@tum.de header.a=rsa-sha256 header.s=tu-postout21 header.b=e7jlBWKB;
	arc=none smtp.remote-ip=129.187.255.138
Received: from postout2.mail.lrz.de (postout2.mail.lrz.de [129.187.255.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7A6606A31A
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 16:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tum.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tum.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tum.de header.i=@tum.de header.a=rsa-sha256 header.s=tu-postout21 header.b=e7jlBWKB
Received: from lxmhs52.srv.lrz.de (localhost [127.0.0.1])
	by postout2.mail.lrz.de (Postfix) with ESMTP id 4jf6PS5ZQfzyWC;
	Tue,  1 Dec 2026 17:52:12 +0100 (CET)
Authentication-Results: postout.lrz.de (amavis); dkim=pass (2048-bit key)
 reason="pass (just generated, assumed good)" header.d=tum.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tum.de; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:to:to:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=tu-postout21; t=1796143932; bh=c54qog18Q3Xi/QJUEdkdheRovyrVtH
	hQd5vqaVk3Szg=; b=e7jlBWKBJy7Fd6kCBoDQhZ2GSAUTc+YYDRdgSHxrpXYiJm
	c/qCsEGkR8bDpjbzkiEc/YonA8/JboIbnQwj1p5Uuib4PNlxtnZnpY7Nn4GnXKrP
	K7bbC8FQ9y+ywfNZ4v3fN3dwOaQAt+Gsv+ZLXizMcCdHNj8OhVnO8A8CCXPZGNIq
	zvIM75Q53zZq5w2GTShfverkca/sqGQdI0x3RkdpkNbbW3ZO5JGUFp4XD+mMHsRr
	7fBtJJev3ArAQNawTB0hrgunY3snfSMQ6jjc0R671d4mwnKQU+VQe76ZKLccHVMt
	tO4YM0nBHXlYttGkOXvvqJSHDcVv0CrVsCDy+ozQ==
X-Virus-Scanned: by amavisd-new at lrz.de in lxmhs52.srv.lrz.de
X-Spam-Flag: NO
X-Spam-Score: -2.868
X-Spam-Level:
Received: from postout2.mail.lrz.de ([127.0.0.1])
 by lxmhs52.srv.lrz.de (lxmhs52.srv.lrz.de [127.0.0.1]) (amavis, port 20024)
 with LMTP id O0Z3WT5SFB2Q; Tue,  1 Dec 2026 17:52:12 +0100 (CET)
Received: from [IPV6:2a09:80c0:50:1:80e:87a2:86a:de98] (unknown [IPv6:2a09:80c0:50:1:80e:87a2:86a:de98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by postout2.mail.lrz.de (Postfix) with ESMTPSA id 4jf6PS1WzXzyWg;
	Tue,  1 Dec 2026 17:52:12 +0100 (CET)
Message-ID: <845e14de-092e-41ad-9a45-203c79b9189d@tum.de>
Date: Tue, 1 Dec 2026 17:52:12 +0100
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] KVM: nSVM: Reject EVENTINJ of #BR/#OF into a 64-bit L2
To: Yosry Ahmed <yosry@kernel.org>
Cc: kvm@vger.kernel.org, seanjc@google.com, pbonzini@redhat.com
References: <20261118133741.1185904-1-manuel.andreas@tum.de>
 <CAO9r8zO480eWUqDA6a-4P_tKv2D9Bd5tKNdG79uUBAVtmT15aw@mail.gmail.com>
 <3aa3966f-3fc5-423e-b44f-007a5db2acc7@tum.de>
 <CAO9r8zPvuiwH2o5CL3bvuKUeiNkedYmrOmpk99+LTKLegf70Yg@mail.gmail.com>
Content-Language: en-US
From: Manuel Andreas <manuel.andreas@tum.de>
Autocrypt: addr=manuel.andreas@tum.de; keydata=
 xjMEY9Zx/RYJKwYBBAHaRw8BAQdALWzRzW9a74DX4l6i8VzXGvv72Vz0qfvj9s7bjBD905nN
 Jk1hbnVlbCBBbmRyZWFzIDxtYW51ZWwuYW5kcmVhc0B0dW0uZGU+wokEExYIADEWIQQuSfNX
 11QV6exAUmOqZGwY4LuingUCY9Zx/QIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEKpkbBjgu6Ke
 McQBAPyP530S365I50I5rM2XjH5Hr9YcUQATD5dusZJMDgejAP9T/wUurwQSuRfm1rK8cNcf
 w4wP3+PLvL+J+kuVku93CM44BGPWcf0SCisGAQQBl1UBBQEBB0AmCAf31tLBD5tvtdZ0XX1B
 yGLUAxhgmFskGyPhY8wOKQMBCAfCeAQYFggAIBYhBC5J81fXVBXp7EBSY6pkbBjgu6KeBQJj
 1nH9AhsMAAoJEKpkbBjgu6Kej6YA/RvJdXMjsD5csifolLw53KX0/ElM22SvaGym1+KiiVND
 AQDy+y+bCXI+J713/AwLBsDxTEXmP7Cp49ZqbAu83NnpBQ==
In-Reply-To: <CAO9r8zPvuiwH2o5CL3bvuKUeiNkedYmrOmpk99+LTKLegf70Yg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/30/26 15:38, Yosry Ahmed wrote:
> On Thu, Nov 26, 2026 at 2:25 AM Manuel Andreas <manuel.andreas@tum.de> wrote:
>>
>> On 11/25/26 22:17, Yosry Ahmed wrote:
>>> On Wed, Nov 18, 2026 at 5:38 AM Manuel Andreas <manuel.andreas@tum.de> wrote:
>>>>
>>>> nested_svm_event_inj_valid_exept() treats BR_VECTOR and OF_VECTOR as
>>>> unconditionally valid for TYPE=3 (exception) injection.  However, the APM
>>>> (Vol 2, 15.20) states that injecting an event that is impossible for the
>>>> guest mode, e.g. #BR into a guest in 64-bit mode, makes VMRUN fail with
>>>> VMEXIT_INVALID.  BOUND and INTO are both invalid in 64-bit mode.
>>>>
>>>> Because the check depends on both the control area (EVENTINJ) and the save
>>>> area (EFER/CR0/CS), add it to nested_svm_check_cached_vmcb12(), which covers
>>>> both nested VMRUN and RSM, rather than to nested_vmcb_check_controls().
>>>>
>>>> Fixes: 7e79f71bca5c ("KVM: nSVM: Add missing consistency check for EVENTINJ")
>>>> Signed-off-by: Manuel Andreas <manuel.andreas@tum.de>
>>>> ---
>>>>  arch/x86/kvm/svm/nested.c | 32 ++++++++++++++++++++++++++++++++
>>>>  1 file changed, 32 insertions(+)
>>>>
>>>> diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
>>>> index 1cecb82702e2..c69d334e3c3c 100644
>>>> --- a/arch/x86/kvm/svm/nested.c
>>>> +++ b/arch/x86/kvm/svm/nested.c
>>>> @@ -378,6 +378,8 @@ static bool nested_svm_event_inj_valid_exept(struct kvm_vcpu *vcpu, u8 vector)
>>>>   * set and:
>>>>   * - The type of event_inj is not one of the defined values.
>>>>   * - The type is SVM_EVTINJ_TYPE_EXEPT, but the vector is not a valid exception.
>>>> + * - The event is impossible in the guest's mode. However this depends on
>>>> + *   save state, see nested_svm_check_event_inj_mode().
>>>>   */
>>>>  static bool nested_svm_check_event_inj(struct kvm_vcpu *vcpu, u32 event_inj)
>>>>  {
>>>> @@ -398,6 +400,31 @@ static bool nested_svm_check_event_inj(struct kvm_vcpu *vcpu, u32 event_inj)
>>>>         return true;
>>>>  }
>>>>
>>>> +/*
>>>> + * #BR and #OF are invalid in 64-bit mode, but not in compatibility mode,
>>>> + * hence the CS.L check. VMRUN ignores EFER.LMA and derives
>>>> + * long mode from EFER.LME, CR0.PG and CR4.PAE, so do the same.
>>>> + */
>>>> +static bool nested_svm_check_event_inj_mode(u32 event_inj,
>>>> +                                           struct vmcb_save_area_cached *save)
>>>> +{
>>>> +       u32 type = event_inj & SVM_EVTINJ_TYPE_MASK;
>>>> +       u8 vector = event_inj & SVM_EVTINJ_VEC_MASK;
>>>> +
>>>> +       if (!(event_inj & SVM_EVTINJ_VALID))
>>>> +               return true;
>>>> +
>>>> +       if (!((save->efer & EFER_LME) && (save->cr0 & X86_CR0_PG) &&
>>>> +            (save->cr4 & X86_CR4_PAE) && (save->cs.attrib & SVM_SELECTOR_L_MASK)))
>>>
>>> Why not check these conditions in nested_svm_event_inj_valid_exept()
>>> for BR_VECTOR and OF_VECTOR?
>>>
>> Thanks for your response!
>> As it stands now, we cannot perform the check there since it needs both control
>> and save state, and we explicitly don't pass save state to
>> nested_vmcb_check_controls(). I documented this in nested_svm_check_event_inj().
>>
>> Obviously, we could change this and pass save state to
>> nested_vmcb_check_controls() and then forward it to
>> nested_svm_check_event_inj(), but I figured this was an explicit design decision.
> 
> Actually I think silently using the cached save area (i.e.
> svm->nested.save) is wrong. On the nested VMRUN path, it establishes a
> subtle dependency on updating the cached save area happening before
> nested_vmcb_check_controls(), which is the case today but without an
> explicit parameter it's easy to miss the dependency.

I'm not sure I understand this, isn't this necessarily the case on the nested
VMRUN path since that is called from nested_svm_copy_vmcb12_to_cache(), which
always first caches the vmcb12 before performing the consistency checks?

> On the restore path (i.e. KVM_SET_NESTED_STATE), it's more complicated
> and I think the code is wrong. I don't think the cached save area is
> up-to-date at this point. I think the source of truth is vmcb02.
> 
> One way to fix this would be to introduce a boolean like check_gpat in
> nested_vmcb_check_save(), together with the save area. Another way
> would be to use the fields from vmcb02 in the restore path, which
> depends on restoring SREGS before NESTED_STATE (which is kinda already
> implicitly the case but not explicitly?).

That is true, I missed the fact that the restore path calls into the consistency
checking functions in a different manner.
> Both options are not great imo.. not sure if it's worth it. What
> practical problem are we trying to fix aside from KVM generally trying
> to do consistency checks in SW rather than letting a HW VMRUN fail?

I'm working on a research project that scrutinizes nested virtualization
implementations and amongst other things finds consistency checks that are not
enforced by a specific hypervisor.
For KVM, this is the only consistency check that is missing (at least on the SVM
side of things..).

In general, I've found that missing consistency checks quickly lead to invalid
vmcs12/vmcb12 instances being accepted by a hypervisor implementation because
things often get "repaired" by the time they reach vmcs02/vmcb02, which is then
an issue of unfaithful emulation.
However, I'm not aware of this being the case here, so it's reasonable if you do
not believe this is worth fixing at this point in time.

Let me know if you'd like me to have a go at another version of this patch that
respects the restore path.
