import 'client_info.dart';

/// Legal texts. English is the client's original; Arabic is our translation of it.
///
/// Markup read by `LegalView`: `## ` is a heading, `• ` is a bullet, any other
/// line is a paragraph.
class LegalContent {
  LegalContent._();

  static const String termsEn =
      '''
Last Updated: ${ClientInfo.termsLastUpdated}
Welcome to MedAlly. These Terms and Conditions ("Terms") govern your access to and use of the MedAlly mobile application and related services. By creating an account or using the App, you acknowledge that you have read, understood, and agreed to be legally bound by these Terms. If you do not agree, you must not use the App.

## 1. Definitions
App: The MedAlly mobile application.
Company / We / Us / Our: The legal owner and operator of MedAlly.
User: Any individual or legal entity using the App.
Medical Professionals: Pharmacists, veterinarians, science graduates, and workers in medical and healthcare-related fields.
Employers: Companies, pharmacies, laboratories, clinics, hospitals, or any medical entities seeking to hire.

## 2. Purpose of the App
MedAlly is a digital recruitment platform designed to connect Medical Professionals with Employers. The App functions solely as a technological intermediary and does not participate in, supervise, or guarantee any employment relationship.

## 3. Eligibility and Account Registration
• Users must be legally eligible to work or recruit under applicable laws.
• All information submitted must be accurate, complete, and current.
• Each User is responsible for all activities conducted through their account.
• MedAlly reserves the right to suspend or terminate accounts that provide false, misleading, or incomplete information.

## 4. Professional Verification and License Responsibility
• Users are solely responsible for the validity, authenticity, and legality of their professional licenses, certificates, and qualifications.
• MedAlly does not guarantee independent verification of medical credentials unless explicitly stated.
• MedAlly shall bear no liability for damages, claims, or consequences arising from invalid, expired, or falsified credentials.

## 5. Employer Obligations
• Employers must publish genuine, lawful, and non-misleading job opportunities.
• Employers are solely responsible for compliance with labor, medical, and regulatory laws.
• MedAlly does not guarantee candidate performance or suitability.

## 6. Fees and Payments
• Certain services may be subject to fees.
• All applicable fees will be disclosed prior to payment.
• Payments are non-refundable unless expressly stated otherwise.

## 7. Disclaimer of Medical Practice and Employment Liability
• MedAlly does not provide medical advice, diagnosis, treatment, or healthcare services of any kind.
• MedAlly does not supervise, monitor, or control the professional conduct, medical practices, or decisions of Users.
• Any medical, pharmaceutical, veterinary, or healthcare services are performed solely by licensed professionals at their own responsibility and discretion.
• MedAlly shall not be liable for any harm, loss, injury, malpractice claims, or regulatory violations arising from medical or healthcare practices conducted by Users.
• Employment relationships, professional engagements, and service agreements are established directly between Users without MedAlly’s involvement.

## 8. Intellectual Property
All intellectual property rights related to MedAlly, including software, content, branding, and trademarks, are owned exclusively by the Company. Unauthorized use is strictly prohibited.

## 9. Limitation of Liability
To the maximum extent permitted by law, MedAlly shall not be liable for any indirect, incidental, consequential, or punitive damages arising from use of the App.

## 10. Termination
MedAlly reserves the right to suspend or terminate access at its sole discretion without prior notice in case of violation of these Terms.

## 11. Governing Law and Jurisdiction
These Terms shall be governed by and construed in accordance with the laws of the Arab Republic of Egypt, and Egyptian courts shall have exclusive jurisdiction.

## 12. Contact Information
Email: ${ClientInfo.officialEmail}

## Refund and Subscription Policy

## 1. Subscription Services
• MedAlly may offer paid subscription plans or premium features for Employers or Users.
• Subscription details, pricing, and duration will be clearly displayed prior to purchase.

## 2. Billing and Renewal
• Subscriptions may be billed on a recurring basis unless canceled by the User.
• Users are responsible for managing their subscriptions through their account settings or the relevant app store.

## 3. Refund Policy
• All payments made to MedAlly are non-refundable, except where required by applicable consumer protection laws.
• No refunds shall be issued for partially used subscription periods.
• MedAlly reserves the right to review refund requests on a case-by-case basis at its sole discretion.

## 4. Service Availability
MedAlly does not guarantee uninterrupted access to paid services and shall not be liable for service interruptions beyond its reasonable control.
''';

  static const String privacyPolicyEn = '''
This Privacy Policy is drafted in accordance with Egyptian Personal Data Protection Law No. 151 of 2020 and its executive regulations.

## 1. Data We Collect
MedAlly may collect and process the following categories of personal data:
• Personal identification data (name, phone number, email address)
• Professional data (qualifications, licenses, certifications, work history)
• Account and usage data (login activity, device information)

## 2. Legal Basis for Processing
Personal data is processed based on one or more of the following legal grounds:
• User consent upon account registration and continued use of the App
• Performance of contractual obligations
• Compliance with legal and regulatory requirements

## 3. Purpose of Data Processing
• Operating and managing the MedAlly platform
• Facilitating recruitment and professional communication
• Improving services and user experience
• Fulfilling legal obligations under Egyptian law

## 4. Data Sharing and Disclosure
• User data may be shared with Employers strictly for recruitment purposes.
• Data will not be sold or shared with third parties for marketing purposes.
• Disclosure may occur if required by law or governmental authorities.

## 5. Data Retention
Personal data is retained only for the period necessary to achieve the purposes for which it was collected, unless a longer retention period is required by law.

## 6. Data Security
MedAlly applies appropriate technical and organizational security measures to protect personal data. Users acknowledge that no electronic system is entirely secure.

## 6A. Data Breach Notification
In the event of a personal data breach that poses a risk to User data, MedAlly shall take reasonable steps to contain and assess the breach.
Where legally required, MedAlly will notify the competent authorities and affected Users in accordance with Egyptian Personal Data Protection Law No. 151 of 2020.
Notifications may be provided via in-app notice, email, or other appropriate communication channels.

## 7. User Rights
In accordance with Law No. 151 of 2020, Users have the right to:
• Access their personal data
• Request correction or update of inaccurate data
• Request deletion or restriction of processing, subject to legal obligations
Requests may be submitted via the official MedAlly contact email.

## 8. Cross-Border Data Processing
If personal data is transferred outside Egypt, such transfer shall comply with applicable laws and regulatory approvals.

## 9. Policy Updates
MedAlly reserves the right to amend this Privacy Policy. Continued use of the App constitutes acceptance of the updated policy.
''';

  static const String termsAr =
      '''
آخر تحديث: ${ClientInfo.termsLastUpdated}
مرحباً بكم في MedAlly. تنظم هذه الشروط والأحكام ("الشروط") وصولكم إلى تطبيق MedAlly للهاتف المحمول والخدمات المرتبطة به واستخدامكم لها. بإنشاء حساب أو استخدام التطبيق، فإنك تقر بأنك قرأت هذه الشروط وفهمتها ووافقت على الالتزام بها قانوناً. إذا كنت لا توافق عليها، فيجب عليك عدم استخدام التطبيق.

## 1. التعريفات
التطبيق: تطبيق MedAlly للهاتف المحمول.
الشركة / نحن / الخاصة بنا: المالك والمشغل القانوني لتطبيق MedAlly.
المستخدم: أي فرد أو كيان قانوني يستخدم التطبيق.
المهنيون الطبيون: الصيادلة، والأطباء البيطريون، وخريجو كليات العلوم، والعاملون في المجالات الطبية والمتعلقة بالرعاية الصحية.
أصحاب العمل: الشركات، أو الصيدليات، أو المعامل، أو العيادات، أو المستشفيات، أو أي جهات طبية تسعى إلى التوظيف.

## 2. الغرض من التطبيق
MedAlly منصة توظيف رقمية صُممت للربط بين المهنيين الطبيين وأصحاب العمل. ويعمل التطبيق بوصفه وسيطاً تقنياً فقط، ولا يشارك في أي علاقة عمل ولا يشرف عليها ولا يضمنها.

## 3. الأهلية وتسجيل الحساب
• يجب أن يكون المستخدمون مؤهلين قانوناً للعمل أو للتوظيف وفقاً للقوانين المعمول بها.
• يجب أن تكون جميع المعلومات المقدمة دقيقة وكاملة ومحدثة.
• يتحمل كل مستخدم المسؤولية عن جميع الأنشطة التي تتم من خلال حسابه.
• تحتفظ MedAlly بالحق في إيقاف أو إنهاء الحسابات التي تقدم معلومات كاذبة أو مضللة أو غير مكتملة.

## 4. التحقق المهني ومسؤولية التراخيص
• يتحمل المستخدمون وحدهم المسؤولية عن صحة وأصالة وقانونية تراخيصهم المهنية وشهاداتهم ومؤهلاتهم.
• لا تضمن MedAlly التحقق المستقل من المؤهلات الطبية ما لم يُنص على ذلك صراحةً.
• لا تتحمل MedAlly أي مسؤولية عن الأضرار أو المطالبات أو العواقب الناشئة عن مؤهلات غير صالحة أو منتهية أو مزورة.

## 5. التزامات أصحاب العمل
• يجب على أصحاب العمل نشر فرص عمل حقيقية وقانونية وغير مضللة.
• يتحمل أصحاب العمل وحدهم مسؤولية الالتزام بقوانين العمل والقوانين الطبية والتنظيمية.
• لا تضمن MedAlly أداء المرشحين أو ملاءمتهم.

## 6. الرسوم والمدفوعات
• قد تخضع بعض الخدمات لرسوم.
• يتم الإفصاح عن جميع الرسوم المستحقة قبل الدفع.
• المدفوعات غير قابلة للاسترداد ما لم يُنص على خلاف ذلك صراحةً.

## 7. إخلاء المسؤولية عن الممارسة الطبية وعلاقات العمل
• لا تقدم MedAlly أي مشورة طبية أو تشخيص أو علاج أو خدمات رعاية صحية من أي نوع.
• لا تشرف MedAlly على السلوك المهني للمستخدمين أو ممارساتهم الطبية أو قراراتهم، ولا تراقبها ولا تتحكم فيها.
• تُؤدى أي خدمات طبية أو صيدلانية أو بيطرية أو صحية بواسطة مهنيين مرخصين فقط، على مسؤوليتهم وتقديرهم الخاص.
• لا تكون MedAlly مسؤولة عن أي ضرر أو خسارة أو إصابة أو مطالبات بسبب الخطأ المهني أو مخالفات تنظيمية ناشئة عن ممارسات طبية أو صحية يقوم بها المستخدمون.
• تنشأ علاقات العمل والارتباطات المهنية واتفاقيات الخدمة مباشرةً بين المستخدمين دون تدخل من MedAlly.

## 8. الملكية الفكرية
جميع حقوق الملكية الفكرية المتعلقة بتطبيق MedAlly، بما في ذلك البرمجيات والمحتوى والهوية التجارية والعلامات التجارية، مملوكة للشركة حصرياً. ويُحظر تماماً استخدامها دون تصريح.

## 9. حدود المسؤولية
إلى أقصى حد يسمح به القانون، لا تكون MedAlly مسؤولة عن أي أضرار غير مباشرة أو عرضية أو تبعية أو عقابية تنشأ عن استخدام التطبيق.

## 10. الإنهاء
تحتفظ MedAlly بالحق في إيقاف الوصول أو إنهائه وفقاً لتقديرها المطلق ودون إشعار مسبق في حالة مخالفة هذه الشروط.

## 11. القانون الواجب التطبيق والاختصاص القضائي
تخضع هذه الشروط لقوانين جمهورية مصر العربية وتُفسر وفقاً لها، وتختص المحاكم المصرية دون غيرها بنظر أي نزاع.

## 12. معلومات التواصل
البريد الإلكتروني: ${ClientInfo.officialEmail}

## سياسة الاشتراك والاسترداد

## 1. خدمات الاشتراك
• قد تقدم MedAlly خطط اشتراك مدفوعة أو مزايا إضافية لأصحاب العمل أو المستخدمين.
• تُعرض تفاصيل الاشتراك وأسعاره ومدته بوضوح قبل الشراء.

## 2. الفوترة والتجديد
• قد تتم فوترة الاشتراكات بشكل دوري متكرر ما لم يقم المستخدم بإلغائها.
• المستخدمون مسؤولون عن إدارة اشتراكاتهم من خلال إعدادات الحساب أو متجر التطبيقات المعني.

## 3. سياسة الاسترداد
• جميع المبالغ المدفوعة إلى MedAlly غير قابلة للاسترداد، إلا إذا اقتضت قوانين حماية المستهلك المعمول بها خلاف ذلك.
• لا تُرد أي مبالغ عن فترات الاشتراك المستخدمة جزئياً.
• تحتفظ MedAlly بالحق في مراجعة طلبات الاسترداد كل حالة على حدة وفقاً لتقديرها المطلق.

## 4. توفر الخدمة
لا تضمن MedAlly الوصول المتواصل إلى الخدمات المدفوعة، ولا تكون مسؤولة عن انقطاع الخدمة لأسباب خارجة عن سيطرتها المعقولة.
''';

  static const String privacyPolicyAr = '''
أُعدت سياسة الخصوصية هذه وفقاً لقانون حماية البيانات الشخصية المصري رقم 151 لسنة 2020 ولائحته التنفيذية.

## 1. البيانات التي نجمعها
قد تجمع MedAlly وتعالج الفئات التالية من البيانات الشخصية:
• بيانات التعريف الشخصية (الاسم، ورقم الهاتف، والبريد الإلكتروني)
• البيانات المهنية (المؤهلات، والتراخيص، والشهادات، والخبرات العملية)
• بيانات الحساب والاستخدام (نشاط تسجيل الدخول، ومعلومات الجهاز)

## 2. الأساس القانوني للمعالجة
تتم معالجة البيانات الشخصية بناءً على واحد أو أكثر من الأسس القانونية التالية:
• موافقة المستخدم عند تسجيل الحساب والاستمرار في استخدام التطبيق
• تنفيذ الالتزامات التعاقدية
• الامتثال للمتطلبات القانونية والتنظيمية

## 3. الغرض من معالجة البيانات
• تشغيل وإدارة منصة MedAlly
• تسهيل التوظيف والتواصل المهني
• تحسين الخدمات وتجربة المستخدم
• الوفاء بالالتزامات القانونية بموجب القانون المصري

## 4. مشاركة البيانات والإفصاح عنها
• قد تتم مشاركة بيانات المستخدم مع أصحاب العمل لأغراض التوظيف فقط.
• لن تُباع البيانات ولن تُشارك مع أطراف ثالثة لأغراض تسويقية.
• قد يتم الإفصاح عن البيانات إذا تطلب القانون أو السلطات الحكومية ذلك.

## 5. الاحتفاظ بالبيانات
يتم الاحتفاظ بالبيانات الشخصية فقط للمدة اللازمة لتحقيق الأغراض التي جُمعت من أجلها، ما لم يتطلب القانون مدة أطول.

## 6. أمن البيانات
تطبق MedAlly إجراءات أمنية تقنية وتنظيمية مناسبة لحماية البيانات الشخصية. ويقر المستخدمون بأنه لا يوجد نظام إلكتروني آمن تماماً.

## 6أ. الإخطار بخرق البيانات
في حالة حدوث خرق للبيانات الشخصية يشكل خطراً على بيانات المستخدمين، تتخذ MedAlly خطوات معقولة لاحتواء الخرق وتقييمه.
وحيثما يقتضي القانون ذلك، تخطر MedAlly الجهات المختصة والمستخدمين المتأثرين وفقاً لقانون حماية البيانات الشخصية المصري رقم 151 لسنة 2020.
وقد يتم الإخطار عبر إشعار داخل التطبيق، أو البريد الإلكتروني، أو غير ذلك من وسائل الاتصال المناسبة.

## 7. حقوق المستخدم
وفقاً للقانون رقم 151 لسنة 2020، يحق للمستخدمين:
• الاطلاع على بياناتهم الشخصية
• طلب تصحيح أو تحديث البيانات غير الدقيقة
• طلب حذف البيانات أو تقييد معالجتها، مع مراعاة الالتزامات القانونية
يمكن تقديم الطلبات عبر البريد الإلكتروني الرسمي لـ MedAlly.

## 8. معالجة البيانات عبر الحدود
إذا تم نقل البيانات الشخصية خارج مصر، فيجب أن يتم هذا النقل وفقاً للقوانين المعمول بها والموافقات التنظيمية.

## 9. تحديثات السياسة
تحتفظ MedAlly بالحق في تعديل سياسة الخصوصية هذه. ويُعد استمرار استخدام التطبيق قبولاً للسياسة المحدثة.
''';
}
